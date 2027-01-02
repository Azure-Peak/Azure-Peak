import type {
  RenderRequest,
  RenderResponse,
} from 'tgui-webworkers/types/renderer_worker';

const getImage = async (url: string): Promise<ImageBitmap> => {
  const res = await fetch(url);
  const blob = await res.blob();
  return await self.createImageBitmap(blob);
};

const loadedImages: Record<string, ImageBitmap> = {};
const getImageRetry = async (
  url: string,
  retries: number,
): Promise<ImageBitmap> => {
  if (url in loadedImages) {
    return loadedImages[url];
  }

  try {
    const image = await getImage(url);
    loadedImages[url] = image;
    return image;
  } catch (e) {
    if (retries > 0) {
      return await getImageRetry(url, retries - 1);
    }
    throw e;
  }
};

const MIN_CROP = 16;

const cropToContent = (source: OffscreenCanvas, imageSize: number) => {
  const { width, height } = source;
  const pixels = source
    .getContext('2d')!
    .getImageData(0, 0, width, height).data;
  let left = width;
  let top = height;
  let right = -1;
  let bottom = -1;
  for (let y = 0; y < height; y++) {
    for (let x = 0; x < width; x++) {
      if (pixels[(y * width + x) * 4 + 3]) {
        left = Math.min(left, x);
        right = Math.max(right, x);
        top = Math.min(top, y);
        bottom = Math.max(bottom, y);
      }
    }
  }

  const canvas = new OffscreenCanvas(imageSize, imageSize);
  if (right < 0) {
    return canvas;
  }
  const contentWidth = right - left + 1;
  const contentHeight = bottom - top + 1;
  const longest = Math.max(contentWidth, contentHeight, MIN_CROP);
  const fit = imageSize / longest;
  const scale = fit >= 1 ? Math.floor(fit) : fit;
  const drawWidth = contentWidth * scale;
  const drawHeight = contentHeight * scale;
  const ctx = canvas.getContext('2d')!;
  ctx.imageSmoothingEnabled = false;
  ctx.drawImage(
    source,
    left,
    top,
    contentWidth,
    contentHeight,
    Math.round((imageSize - drawWidth) / 2),
    Math.round((imageSize - drawHeight) / 2),
    drawWidth,
    drawHeight,
  );
  return canvas;
};

self.onmessage = async (e: MessageEvent<RenderRequest>) => {
  const { id, imageSize, iconRef, iconStates, offsetX, crop } = e.data;
  if (
    id === undefined ||
    imageSize === undefined ||
    iconRef === undefined ||
    iconStates === undefined ||
    offsetX === undefined
  ) {
    console.log('got weird data packet:', e.data);
    return;
  }
  let canvas = new OffscreenCanvas(imageSize, imageSize);
  let ctx = canvas.getContext('2d', { alpha: true })!;
  // Pixel art please
  ctx.imageSmoothingEnabled = false;

  // Load and smash all states in order
  for (const state of iconStates) {
    let image: ImageBitmap;
    try {
      image = await getImageRetry(`${iconRef}?state=${state}&dir=2&frame=1`, 3);
    } catch (e) {
      ctx.fillStyle = '#ff0000';
      ctx.fillRect(0, 0, imageSize, imageSize);
      return;
    }

    if (crop) {
      if (canvas.width !== image.width || canvas.height !== image.height) {
        canvas = new OffscreenCanvas(image.width, image.height);
        ctx = canvas.getContext('2d', { alpha: true })!;
      }
      ctx.drawImage(image, 0, 0);
      continue;
    }

    // calculating new offset via centerline
    const aspectRatio = image.width / image.height;
    // we cannot use image.width because our resize caps based on height,
    // and we allow width to exceed bounds
    const resizeRatio = imageSize / image.height;

    // Step 1: offsetX moves centerline to x = 16 (because world.icon_size = 32)
    // so to move it to zero, we have to subtract 16
    const originalToZero = offsetX - 16;
    // Step 2: To move our resized box's centerline to 0, we have to scale
    // originalToZero by the resize ratio
    const resizedtoZero = originalToZero * resizeRatio;
    // Step 3: Our target centerline is always imageSize / 2, so we just add
    // that back in to transform our centerline-zero image to the correct location
    const offsetToUse = resizedtoZero + imageSize / 2;

    // Draw the image to the canvas
    ctx.drawImage(image, offsetToUse, 0, imageSize * aspectRatio, imageSize);
  }

  if (crop) {
    canvas = cropToContent(canvas, imageSize);
  }

  const blob = await canvas.convertToBlob({ type: 'image/webp', quality: 1.0 });
  const res: RenderResponse = { id, blob };
  self.postMessage(res);
};

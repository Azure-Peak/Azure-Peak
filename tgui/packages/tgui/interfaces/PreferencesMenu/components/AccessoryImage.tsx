import { useEffect, useState } from 'react';
import { renderer } from 'tgui-webworkers';

type AccessoryImageProps = {
  iconRef: string;
  iconStates: string[];
  offsetX: number;
  imageSize: number;
};

export const AccessoryImage = (props: AccessoryImageProps) => {
  const { iconRef, iconStates, offsetX, imageSize } = props;
  const [image, setImage] = useState<string | null>(null);
  const states = iconStates.filter(Boolean);
  const id = `${iconRef}${states.join()}@${imageSize}`;

  useEffect(() => {
    if (!states.length) {
      return;
    }
    let url: string | null = null;
    let cancelled = false;
    renderer
      .render(id, iconRef, states, offsetX, imageSize, true)
      .then((blob) => {
        if (!cancelled) {
          url = URL.createObjectURL(blob);
          setImage(url);
        }
      });
    return () => {
      cancelled = true;
      setImage(null);
      if (url) {
        URL.revokeObjectURL(url);
      }
    };
  }, [id, offsetX]);

  return (
    <div style={{ width: `${imageSize}px`, height: `${imageSize}px` }}>
      {image ? (
        <img
          src={image}
          alt=""
          width={imageSize}
          height={imageSize}
          draggable={false}
        />
      ) : null}
    </div>
  );
};

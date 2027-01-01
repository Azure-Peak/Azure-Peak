export type RenderRequest = {
  id: string;
  imageSize: number;
  iconRef: string;
  iconStates: string[];
  offsetX: number;
  crop?: boolean;
};

export type RenderResponse = {
  id: string;
  blob: Blob;
};

import { type ReactNode, useEffect, useState } from 'react';

const CHUNK = 40;

const scrollParentOf = (element: HTMLElement) => {
  let node = element.parentElement;
  while (node) {
    const { overflowY } = getComputedStyle(node);
    if (overflowY === 'auto' || overflowY === 'scroll') {
      return node;
    }
    node = node.parentElement;
  }
  return null;
};

export const useSeen = () => {
  const [element, setElement] = useState<HTMLDivElement | null>(null);
  const [seen, setSeen] = useState(false);

  useEffect(() => {
    if (seen || !element) {
      return;
    }
    const observer = new IntersectionObserver(
      (entries) => {
        if (entries.some((entry) => entry.isIntersecting)) {
          setSeen(true);
        }
      },
      { root: scrollParentOf(element), rootMargin: '100px 0px' },
    );
    observer.observe(element);
    return () => observer.disconnect();
  }, [seen, element]);

  return { seen, ref: setElement };
};

export const useIncrementalLimit = (
  total: number,
  resetKey?: string,
  atLeast = 0,
) => {
  const [grown, setLimit] = useState(CHUNK);
  const [end, setEnd] = useState<HTMLDivElement | null>(null);
  const limit = Math.max(grown, atLeast + CHUNK);
  const more = limit < total;

  useEffect(() => {
    setLimit(CHUNK);
  }, [resetKey]);

  useEffect(() => {
    if (!more || !end) {
      return;
    }
    const observer = new IntersectionObserver(
      (entries) => {
        if (entries[0].isIntersecting) {
          setLimit(limit + CHUNK);
        }
      },
      { root: scrollParentOf(end), rootMargin: '0px 0px 600px 0px' },
    );
    observer.observe(end);
    return () => observer.disconnect();
  }, [more, limit, end]);

  const sentinel = more ? <div ref={setEnd} style={{ height: '1px' }} /> : null;

  return { limit, sentinel };
};

export const IncrementalList = (props: {
  children: ReactNode[];
  atLeast?: number;
}) => {
  const { children, atLeast } = props;
  const { limit, sentinel } = useIncrementalLimit(
    children.length,
    undefined,
    atLeast,
  );

  return (
    <>
      {children.slice(0, limit)}
      {sentinel}
    </>
  );
};

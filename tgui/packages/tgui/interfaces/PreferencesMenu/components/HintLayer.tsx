import { useEffect, useLayoutEffect, useRef, useState } from 'react';
import { createPortal } from 'react-dom';

const GAP = 6;
const TARGET = '[data-hint], [data-hint-clipped]';

type Hint = { text: string; anchor: DOMRect };

const overflows = (element: Element) =>
  element.clientWidth > 0 &&
  (element.scrollWidth > element.clientWidth ||
    element.scrollHeight > element.clientHeight + 1);

const isClipped = (element: Element) =>
  [element, ...element.querySelectorAll('*')].some(
    (part) =>
      getComputedStyle(part).overflowX === 'hidden' && overflows(part),
  );

const hintFor = (target: Element) => {
  const text = target.getAttribute('data-hint');
  if (text) {
    return text;
  }
  return isClipped(target) ? target.getAttribute('data-hint-clipped') : null;
};

export const HintLayer = () => {
  const [hint, setHint] = useState<Hint | null>(null);
  const box = useRef<HTMLDivElement>(null);

  useEffect(() => {
    let current: Element | null = null;

    const onOver = (event: MouseEvent) => {
      const target =
        event.target instanceof Element ? event.target.closest(TARGET) : null;
      if (target === current) return;
      current = target;
      const text = target && hintFor(target);
      setHint(text ? { text, anchor: target.getBoundingClientRect() } : null);
    };
    const hide = () => setHint(null);
    const reset = () => {
      current = null;
      hide();
    };

    document.addEventListener('mouseover', onOver);
    document.documentElement.addEventListener('mouseleave', reset);
    document.addEventListener('pointerdown', hide, true);
    document.addEventListener('scroll', hide, true);
    return () => {
      document.removeEventListener('mouseover', onOver);
      document.documentElement.removeEventListener('mouseleave', reset);
      document.removeEventListener('pointerdown', hide, true);
      document.removeEventListener('scroll', hide, true);
    };
  }, []);

  useLayoutEffect(() => {
    if (!hint || !box.current) return;
    const { anchor } = hint;
    const { width, height } = box.current.getBoundingClientRect();
    const left = anchor.left + (anchor.width - width) / 2;
    const below = anchor.bottom + GAP;
    const fitsBelow = below + height + GAP <= window.innerHeight;
    box.current.style.left = `${Math.max(GAP, Math.min(left, window.innerWidth - width - GAP))}px`;
    box.current.style.top = `${fitsBelow ? below : Math.max(GAP, anchor.top - height - GAP)}px`;
  }, [hint]);

  return hint
    ? createPortal(
        <div ref={box} className="Tooltip PreferencesMenu__HintLayer">
          {hint.text}
        </div>,
        document.body,
      )
    : null;
};

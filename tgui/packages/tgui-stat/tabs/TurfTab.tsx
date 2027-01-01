import { type MouseEvent, memo, useEffect, useRef, useState } from 'react';
import { useStat } from '../store';

const RETRY_DELAY = 500;
const RETRY_LIMIT = 50;

type ClickModifiers = {
  button: number;
  shiftKey: boolean;
  ctrlKey: boolean;
  altKey: boolean;
};

export function atomClickHref(atomRef: string, click: ClickModifiers): string {
  let href = `byond://?src=${atomRef};statpanel_item_click=`;
  if (click.button === 1) {
    href += 'middle';
  } else if (click.button === 2) {
    href += 'right';
  } else {
    href += 'left';
  }
  if (click.shiftKey) {
    href += ';statpanel_item_shiftclick=1';
  }
  if (click.ctrlKey) {
    href += ';statpanel_item_ctrlclick=1';
  }
  if (click.altKey) {
    href += ';statpanel_item_altclick=1';
  }
  return href;
}

function clickAtom(event: MouseEvent, atomRef: string): void {
  event.preventDefault();
  window.location.href = atomClickHref(atomRef, event);
}

function suppress(event: MouseEvent): void {
  event.preventDefault();
}

type TurfIconProps = { atomRef: string | null; src: string };

function TurfIcon(props: TurfIconProps) {
  const { atomRef, src } = props;
  const [attempt, setAttempt] = useState(0);
  const timer = useRef<ReturnType<typeof setTimeout> | undefined>(undefined);

  useEffect(() => {
    return () => clearTimeout(timer.current);
  }, []);

  return (
    <img
      id={atomRef ?? undefined}
      className="turf-icon"
      src={attempt ? `${src}#${attempt - 1}` : src}
      onError={() => {
        if (attempt > RETRY_LIMIT) {
          return;
        }
        clearTimeout(timer.current);
        timer.current = setTimeout(() => {
          setAttempt((current) => current + 1);
        }, RETRY_DELAY);
      }}
    />
  );
}

type TurfRowProps = {
  name: string;
  atomRef: string | null;
  icon: string | null;
};

const TurfRow = memo(function TurfRow(props: TurfRowProps) {
  const { name, atomRef, icon } = props;
  return (
    <div
      className="turf-entry"
      data-fullname={name}
      onMouseDown={atomRef ? (event) => clickAtom(event, atomRef) : undefined}
      onContextMenu={suppress}
    >
      {icon ? <TurfIcon key={icon} atomRef={atomRef} src={icon} /> : null}
      <span className="link turf-name">{name}</span>
    </div>
  );
});

export function TurfTab() {
  const rows = useStat('turf');
  const seen = new Set<string>();
  return (
    <div className="turf-grid">
      {rows.map((row, index) => {
        let key = row[1] ?? `row-${index}`;
        if (seen.has(key)) {
          key = `${key}-${index}`;
        }
        seen.add(key);
        return (
          <TurfRow key={key} name={row[0]} atomRef={row[1]} icon={row[2]} />
        );
      })}
    </div>
  );
}

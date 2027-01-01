import { memo } from 'react';
import { useStat } from '../store';
import { sameList } from '../tabs';
import type { Cell, StatusPart } from '../types';

export type StatusLine = {
  plain: boolean;
  cells: Cell[];
  links: string[];
};

export function buildStatusLines(parts: StatusPart[]): StatusLine[] {
  const lines: StatusLine[] = [];
  for (const part of parts) {
    if (!Array.isArray(part)) {
      lines.push({ plain: true, cells: [String(part)], links: [] });
      continue;
    }
    if ((part[0] ?? '').trim() === 'same_line') {
      const last = lines[lines.length - 1];
      if (last) {
        last.links.push(part[1] ?? '', part[2] ?? '');
      }
      continue;
    }
    lines.push({ plain: false, cells: part, links: [] });
  }
  return lines;
}

function ExtraLinks(props: { links: string[] }) {
  const { links } = props;
  const anchors = [];
  for (let i = 0; i < links.length; i += 2) {
    anchors.push(
      <a key={i} href={`byond://?${links[i + 1]}`}>
        {links[i]}
      </a>,
    );
  }
  return anchors;
}

const StatusRow = memo(
  function StatusRow(props: StatusLine) {
    const { plain, cells, links } = props;
    const first = cells[0] ?? '';
    if (plain) {
      if (first.trim() === '') {
        return <br />;
      }
      return (
        <div>
          {first}
          <ExtraLinks links={links} />
        </div>
      );
    }
    if (first === 'tod') {
      const key = cells[1] ?? '';
      const text = cells[2] ?? '';
      const word = key.charAt(0).toUpperCase() + key.slice(1);
      let at = text.indexOf(word);
      if (word === 'Dae') {
        at = text.indexOf(word, at + 1);
      }
      if (at === -1) {
        return (
          <div>
            {text}
            <ExtraLinks links={links} />
          </div>
        );
      }
      return (
        <div>
          {text.slice(0, at)}
          <span className={`tod-${key}`}>{word}</span>
          {text.slice(at + word.length)}
          <ExtraLinks links={links} />
        </div>
      );
    }
    if (first === 'load') {
      if (cells[3] !== undefined && cells[3] !== null) {
        return (
          <div>
            {cells[2]}
            <span className={`load-${cells[1]}`}>{cells[3]}</span>
            <ExtraLinks links={links} />
          </div>
        );
      }
      return (
        <div className={`load-${cells[1]}`}>
          {cells[2]}
          <ExtraLinks links={links} />
        </div>
      );
    }
    if (first.trim() === '') {
      return <br />;
    }
    return (
      <div>
        {first}
        {cells[2] ? <a href={`byond://?${cells[2]}`}>{cells[1]}</a> : null}
        <ExtraLinks links={links} />
      </div>
    );
  },
  (prev, next) =>
    prev.plain === next.plain &&
    sameList(prev.cells, next.cells) &&
    sameList(prev.links, next.links),
);

export function StatusTab() {
  const parts = useStat('status');
  const lines = buildStatusLines(parts);
  return (
    <div className="stat-rows">
      {lines.map((line, index) => (
        <StatusRow key={index} {...line} />
      ))}
    </div>
  );
}

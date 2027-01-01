import { memo } from 'react';
import { runVerb } from '../focus';
import { useStat } from '../store';
import type { Cell } from '../types';

type McRowProps = {
  state: Cell;
  name: Cell;
  entry: Cell;
  target: Cell;
  verb: Cell;
  token: string | null;
};

const McRow = memo(function McRow(props: McRowProps) {
  const { state, name, entry, target, verb, token } = props;
  let cell: React.ReactNode = entry;
  if (target) {
    cell = (
      <a href={`byond://?_src_=vars;admin_token=${token};Vars=${target}`}>
        {entry}
      </a>
    );
  } else if (verb) {
    cell = (
      <a
        href="#"
        onClick={(event) => {
          event.preventDefault();
          runVerb(verb);
        }}
      >
        {entry}
      </a>
    );
  }
  return (
    <tr>
      <td className="monospace">{state}</td>
      <td>{name}</td>
      <td>{cell}</td>
    </tr>
  );
});

export function McTab() {
  const rows = useStat('mc');
  const token = useStat('hrefToken');
  return (
    <table>
      <tbody>
        {rows.map((row, index) => (
          <McRow
            key={index}
            state={row[0]}
            name={row[1]}
            entry={row[2]}
            target={row[3]}
            verb={row[4]}
            token={token}
          />
        ))}
      </tbody>
    </table>
  );
}

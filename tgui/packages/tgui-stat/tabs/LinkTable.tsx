import type { Cell } from '../types';

type LinkTableProps = {
  rows: Cell[][];
  hrefFor: (row: Cell[]) => string | null;
};

export function LinkTable(props: LinkTableProps) {
  const { rows, hrefFor } = props;
  return (
    <table>
      <tbody>
        {rows.map((row, index) => {
          const href = hrefFor(row);
          return (
            <tr key={index}>
              <td>{row[0]}</td>
              <td>{href ? <a href={href}>{row[1]}</a> : row[1]}</td>
            </tr>
          );
        })}
      </tbody>
    </table>
  );
}

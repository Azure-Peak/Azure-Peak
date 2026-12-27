import { INK_SOFT, tintedInk } from '../common/parchment';
import { NAME_COLOR } from './PersonEntry';
import { frameStyle, gridStyle, SealedNote, TabHeading } from './shared';
import type { NotableEntry, NotablesSnapshot } from './types';

const NotableCard = (props: { notable: NotableEntry }) => {
  const { title, color, unit, person } = props.notable;
  return (
    <div
      style={{
        ...frameStyle(color),
        overflowWrap: 'anywhere',
        textAlign: 'center',
      }}
    >
      <div style={{ color: tintedInk(color), fontSize: '1.15em' }}>{title}</div>
      {!person && (
        <div style={{ color: INK_SOFT, padding: '20px 0' }}>Nobody</div>
      )}
      {!!person && (
        <>
          {!!person.portrait && (
            <img
              src={`data:image/png;base64,${person.portrait}`}
              style={{
                display: 'block',
                height: '64px',
                imageRendering: 'pixelated',
                margin: '10px auto 0 auto',
                width: '128px',
              }}
            />
          )}
          <div style={{ color: NAME_COLOR, marginTop: '8px' }}>
            {person.name}
          </div>
          <div style={{ color: INK_SOFT, fontStyle: 'italic' }}>
            {person.job}
          </div>
          <div>
            (with{' '}
            <span style={{ color: tintedInk(color) }}>
              {person.value} {unit}
            </span>
            )
          </div>
        </>
      )}
    </div>
  );
};

export const NotablesTab = (props: { notables: NotablesSnapshot }) => (
  <>
    <TabHeading color="#e6a962">Notable People</TabHeading>
    {!!props.notables.sealed && <SealedNote />}
    <div style={{ ...gridStyle(4), margin: '0 auto', width: '92%' }}>
      {props.notables.people.map((notable) => (
        <NotableCard key={notable.title} notable={notable} />
      ))}
    </div>
  </>
);

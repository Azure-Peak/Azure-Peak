import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  cardStyle,
  FONT_SMALL,
  INK_SOFT,
  pageStyle,
  rulerStyle,
  subtitleStyle,
  TITLE,
  titleStyle,
} from './common/parchment';

type Offering = {
  ref: string;
  name: string;
  icon: string;
};

type Data = {
  offerings: Offering[];
};

export const OfferingsVault = () => {
  const { data } = useBackend<Data>();

  return (
    <Window width={600} height={500} theme="parchment">
      <Window.Content scrollable>
        <div style={pageStyle}>
          <div style={titleStyle}>OFFERINGS VAULT</div>
          <div style={subtitleStyle}>Consecrated offerings of the Church</div>
          <div style={rulerStyle} />
          {!data.offerings.length ? (
            <div style={{ ...cardStyle, textAlign: 'center', color: INK_SOFT }}>
              The vault holds no offerings.
            </div>
          ) : (
            <div style={{ display: 'flex', flexWrap: 'wrap', gap: 10 }}>
              {data.offerings.map((offering) => (
                <div
                  key={offering.ref}
                  style={{
                    ...cardStyle,
                    width: 150,
                    textAlign: 'center',
                    color: TITLE,
                    fontSize: FONT_SMALL,
                  }}
                >
                  <img
                    src={`data:image/png;base64,${offering.icon}`}
                    alt=""
                    style={{
                      width: 48,
                      height: 48,
                      objectFit: 'contain',
                      imageRendering: 'pixelated',
                    }}
                  />
                  <div>{offering.name}</div>
                </div>
              ))}
            </div>
          )}
        </div>
      </Window.Content>
    </Window>
  );
};

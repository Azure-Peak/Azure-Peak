import { useState } from 'react';
import { Button, Tabs } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';
import { capitalizeFirst } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { FONT_TITLE, INK_SOFT, ParchmentPage } from './common/parchment';

type Offer = {
  id: string;
  desc: string;
  cost: number;
  buyer: string | null;
  blocked: string | null;
  affordable: BooleanLike;
};

type Category = {
  name: string;
  active: BooleanLike;
  offers: Offer[];
};

type Data = {
  triumphs: number;
  categories: Category[];
};

export const TriumphShop = () => {
  const { act, data } = useBackend<Data>();
  const { triumphs, categories } = data;
  const [tab, setTab] = useState(categories[0]?.name);
  const category = categories.find(({ name }) => name === tab);

  const offerLabel = (offer: Offer) => {
    if (offer.blocked) {
      return offer.blocked;
    }
    return category?.active ? 'Unbuy' : 'Buy';
  };

  return (
    <Window title="Triumphs" theme="parchment" width={500} height={560}>
      <Window.Content>
        <ParchmentPage style={{ height: '100%', padding: '10px' }}>
          <div
            className="Parchment__Note"
            style={{
              flex: 'none',
              fontSize: FONT_TITLE,
              fontWeight: 'bold',
              textAlign: 'center',
            }}
          >
            I have {triumphs} Triumphs
          </div>
          <div style={{ flex: 'none', margin: '10px 0' }}>
            <Tabs fluid>
              {categories.map(({ name }) => (
                <Tabs.Tab
                  key={name}
                  textAlign="center"
                  selected={name === tab}
                  onClick={() => setTab(name)}
                >
                  {capitalizeFirst(name.toLowerCase())}
                </Tabs.Tab>
              ))}
            </Tabs>
          </div>
          <div className="Parchment__Sheet Parchment__Scroll">
            <table className="Parchment__Table">
              <thead>
                <tr>
                  <th>Description</th>
                  <th style={{ width: '40px', textAlign: 'right' }}>Cost</th>
                  <th style={{ width: '110px', textAlign: 'center' }}>
                    Redeem
                  </th>
                </tr>
              </thead>
              <tbody>
                {category?.offers.length ? (
                  category.offers.map((offer) => (
                    <tr key={offer.id}>
                      <td>
                        {offer.desc}
                        {!!offer.buyer && (
                          <div style={{ color: INK_SOFT }}>
                            Bought by: {offer.buyer}
                          </div>
                        )}
                      </td>
                      <td style={{ textAlign: 'right' }}>{offer.cost}</td>
                      <td>
                        <Button
                          fluid
                          textAlign="center"
                          disabled={!!offer.blocked || !offer.affordable}
                          onClick={() =>
                            act(category.active ? 'unbuy' : 'buy', {
                              id: offer.id,
                            })
                          }
                        >
                          {offerLabel(offer)}
                        </Button>
                      </td>
                    </tr>
                  ))
                ) : (
                  <tr>
                    <td colSpan={3}>Currently nothing</td>
                  </tr>
                )}
              </tbody>
            </table>
          </div>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};

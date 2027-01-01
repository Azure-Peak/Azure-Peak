import { ColorButton, ensureColorHash, PrefRow } from 'pm/components';
import { usePopupId } from 'pm/popups';
import { ReactSortable } from 'react-sortablejs';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button, Icon, Section } from 'tgui-core/components';
import type { Marking, MarkingsData } from '../data';

export const SubtabMarkings = () => {
  const { act, data } = useBackendStrict<MarkingsData>();
  const { marking_zones } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section
      fill
      scrollable
      className="PreferencesMenu__Section__NoChildPadding"
    >
      <Box className="PreferencesMenu__Markings__Header">
        <Button onClick={() => act('marking_use_preset')}>Presets</Button>
        <Button onClick={() => act('marking_reset_all_colors')}>
          Reset Colors
        </Button>
      </Box>
      <Box className="PreferencesMenu__Grid PreferencesMenu__Markings">
        {marking_zones.map((zone) => (
          <Section
            key={zone.zone}
            title={zone.name}
            buttons={
              <Button
                disabled={!zone.may_add}
                icon="plus"
                onClick={() => setPopupId('MarkingSelect', { zone: zone.zone })}
              >
                Add
              </Button>
            }
          >
            <Box className="PreferencesMenu__Markings__Zone">
              {zone.markings ? (
                <ReactSortable
                  list={zone.markings.map((m) => ({ id: m.key, ...m }))}
                  setList={(list) => {
                    // Only update on order change
                    if (
                      list.map((v) => v.id).join('') !==
                      zone.markings?.map((m) => m.key).join('')
                    ) {
                      // Reshape it into the correct format
                      // We have [{ key: "Nose", color: "#FF0000" }, { key: "Eyeliner", color: "#FF0000" }]
                      // We need { "Nose": "FF0000", "Eyeliner": "FF0000" }
                      const new_zone = list.reduce(
                        (obj, item) =>
                          Object.assign(obj, {
                            [item.key]: item.color.substring(1),
                          }),
                        {},
                      );
                      act('reorder_zone', {
                        zone: zone.zone,
                        new_zone,
                      });
                    }
                  }}
                >
                  {zone.markings.map((marking) => (
                    <MarkingItem
                      key={marking.key}
                      marking={marking}
                      zone={zone.zone}
                    />
                  ))}
                </ReactSortable>
              ) : (
                <Box italic color="label">
                  No markings selected.
                </Box>
              )}
            </Box>
          </Section>
        ))}
      </Box>
    </Section>
  );
};

const MarkingItem = ({ marking, zone }: { marking: Marking; zone: string }) => {
  const { act } = useBackendStrict();
  const params = { key: zone, name: marking.key };

  return (
    <Box className="PreferencesMenu__Markings__Item">
      <Icon name="grip-vertical" />
      <PrefRow.Pick
        value={marking.key}
        onClick={() => act('change_marking', params)}
        extra={
          <>
            <ColorButton
              backgroundColor={marking.color}
              tooltip={ensureColorHash(marking.color)}
              onClick={() => act('marking_change_color', params)}
            />
            <Button
              icon="rotate-left"
              tooltip="Reset Color"
              onClick={() => act('marking_reset_color', params)}
            />
            <Button
              icon="times"
              tooltip="Remove"
              onClick={() => act('remove_marking', params)}
            />
          </>
        }
      />
    </Box>
  );
};

import type { LoadoutState } from 'pm/tabs/CharacterCreator/data';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button } from 'tgui-core/components';

export const SavedLoadouts = (props: { loadout: LoadoutState }) => {
  const { saved_loadouts, max_points } = props.loadout;
  const { act } = useBackendStrict();

  return (
    <>
      <div className="PreferencesMenu__Loadout__Search">
        Saved Loadouts are shared by all your characters.
      </div>
      <div className="PreferencesMenu__Loadout__Items">
        {saved_loadouts.map((saved, i) => {
          const index = i + 1;
          return (
            <div key={index} className="PreferencesMenu__Loadout__Saved">
              <span className="PreferencesMenu__Loadout__Name">
                {saved ? saved.name : <i>Empty</i>}
              </span>
              <span>{saved ? `${saved.count} items` : null}</span>
              <Box
                as="span"
                color={saved && saved.cost > max_points ? 'bad' : undefined}
              >
                {saved ? `${saved.cost}pt` : null}
              </Box>
              <Button
                disabled={!saved}
                onClick={() => act('loadout_library_load', { index })}
              >
                Load
              </Button>
              <Button onClick={() => act('loadout_library_save', { index })}>
                Save
              </Button>
              <Button.Confirm
                disabled={!saved}
                confirmContent="Delete?"
                onClick={() => act('loadout_library_delete', { index })}
              >
                Delete
              </Button.Confirm>
            </div>
          );
        })}
      </div>
    </>
  );
};

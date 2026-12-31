import { useBackendStrict } from 'tgui/backend';
import { Button } from 'tgui-core/components';

/**
 * Save/Undo buttons shown in the preferences menu header.
 */
export const SaveUndo = () => {
  const { act } = useBackendStrict();

  return (
    <>
      <Button data-sfx="save" icon="floppy-disk" onClick={() => act('save')}>
        Save
      </Button>
      <Button.Confirm
        confirmIcon="exclamation-triangle"
        confirmContent="Reset all changes?"
        icon="rotate-left"
        tooltip="Go back to your last save."
        tooltipPosition="bottom-end"
        onClick={() => act('load')}
      >
        Undo
      </Button.Confirm>
    </>
  );
};

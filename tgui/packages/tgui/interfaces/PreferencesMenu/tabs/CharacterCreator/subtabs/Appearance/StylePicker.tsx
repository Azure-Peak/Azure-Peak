import { AccessoryImage, PrefRow } from 'pm/components';
import { searchItems } from 'pm/search';
import { NavButton } from 'pm/shell/NavButton';
import type { Customizer } from 'pm/tabs/CharacterCreator/data';
import { useEffect, useRef, useState } from 'react';
import { IncrementalList } from 'tgui/interfaces/common/IncrementalList';
import { Box, Input } from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import { useStyles } from './useStyles';

const IMAGE_SIZE = 80;

type StylePickerProps = {
  customizer: Customizer;
  onClose: () => void;
};

export const StylePicker = (props: StylePickerProps) => {
  const { customizer, onClose } = props;
  const { styles, selected, step, pick } = useStyles(customizer);
  const [query, setQuery] = useState('');
  const selectedTile = useRef<HTMLButtonElement>(null);
  const scrolled = useRef(false);

  const results = searchItems(query, {
    items: styles,
    getName: (style) => style.name,
  });
  const selectedIndex = results.findIndex((style) => style.path === selected);

  useEffect(() => {
    selectedTile.current?.scrollIntoView({
      block: scrolled.current ? 'nearest' : 'center',
    });
    scrolled.current = !!selectedTile.current;
  }, [selected, query, styles.length]);

  useEffect(() => {
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === 'Escape') {
        onClose();
      } else if (event.target instanceof HTMLInputElement) {
        return;
      } else if (event.key === 'ArrowLeft') {
        step(-1, results);
      } else if (event.key === 'ArrowRight') {
        step(1, results);
      } else {
        return;
      }
      event.preventDefault();
    };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  });

  return (
    <Box className="PreferencesMenu__StylePicker">
      <Box className="PreferencesMenu__StylePicker__Head">
        <NavButton variant="tab" onClick={onClose}>
          Back
        </NavButton>
        <Box className="PreferencesMenu__StylePicker__Title">
          {customizer.name}
        </Box>
        {customizer.choices.has_custom_hair ? (
          <Box className="PreferencesMenu__StylePicker__Warning">
            Changing style clears your custom hair.
          </Box>
        ) : null}
      </Box>
      <PrefRow.Pick
        label="Style"
        value={customizer.choices.accessory?.name ?? 'None'}
        onClick={() =>
          selectedTile.current?.scrollIntoView({ block: 'center' })
        }
        onStep={(by) => step(by, results)}
        extra={`${selectedIndex + 1 || '-'} / ${results.length}`}
      />
      <Input
        fluid
        placeholder="Search..."
        value={query}
        onChange={setQuery}
      />
      <Box className="PreferencesMenu__StylePicker__List">
        <Box className="PreferencesMenu__StylePicker__Grid">
          <IncrementalList atLeast={selectedIndex + 1}>
            {results.map((style) => (
              <button
                key={style.path}
                ref={style.path === selected ? selectedTile : undefined}
                type="button"
                aria-pressed={style.path === selected}
                data-hint-clipped={style.name}
                className={classes([
                  'PreferencesMenu__StylePicker__Tile',
                  style.path === selected &&
                    'PreferencesMenu__StylePicker__Tile--selected',
                ])}
                onClick={() => pick(style.path)}
              >
                <AccessoryImage
                  iconRef={style.icon}
                  iconStates={style.preview_states}
                  offsetX={style.pixel_x}
                  imageSize={IMAGE_SIZE}
                />
                <span>{style.name}</span>
              </button>
            ))}
          </IncrementalList>
        </Box>
        {results.length ? null : (
          <Box className="PreferencesMenu__StylePicker__Empty">No matches</Box>
        )}
      </Box>
    </Box>
  );
};

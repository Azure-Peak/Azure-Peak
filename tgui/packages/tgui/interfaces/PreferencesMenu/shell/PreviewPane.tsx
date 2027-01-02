import { Headshot, HeadshotLink, PrefRow } from 'pm/components';
import { useConstantPrefs } from 'pm/constant_data';
import { usePopupId } from 'pm/popups';
import type { AllPagesData } from 'pm/tabs/CharacterCreator/data';
import { useEffect } from 'react';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button, ByondUi, Dropdown, Stack } from 'tgui-core/components';
import { decodeHtmlEntities } from 'tgui-core/string';

import { NavButton, NavStrip } from './NavButton';

export const PreviewPane = () => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<AllPagesData>();
  const {
    character_preview_view,
    headshot_artist_credit,
    headshot_artist_link,
    headshot_link,
    preview_background,
    preview_boner_state,
    preview_four_facings,
  } = data;
  const [popupId] = usePopupId();

  const previewVisible = !!character_preview_view && !popupId;

  // The ByondUi map control gets unmounted/remounted every time a popup
  // opens/closes or the user leaves/returns to this tab (see below), and
  // each fresh instance needs its own kick or it can render at native
  // (tiny) resolution instead of being magnified to full size.
  useEffect(() => {
    if (previewVisible) {
      window.dispatchEvent(new Event('resize'));
    }
  }, [previewVisible]);

  return (
    <Box className="PreferencesMenu__PreviewPane">
      <Stack vertical>
        <Stack.Item className="PreferencesMenu__PreviewPane__View">
          {/* This needs to be turned off when there's a popup because otherwise it'll intersect */}
          {previewVisible ? (
            <ByondUi
              params={{
                id: character_preview_view,
                type: 'map',
              }}
              width="100%"
              height="100%"
            />
          ) : (
            <Box width="100%" height="100%" position="relative">
              {/* Stand in for preview */}
              <Box
                backgroundColor="black"
                position="absolute"
                width="100%"
                height="100%"
              />
              <Box position="absolute" top={6} left={6}>
                YCH
              </Box>
            </Box>
          )}
        </Stack.Item>
        <Stack.Item className="PreferencesMenu__PreviewPane__Sides">
          <NavStrip>
            <NavButton
              variant="tab"
              width="0"
              selected={!preview_four_facings}
              onClick={() => act('set_preview_four_facings', { value: 0 })}
            >
              One Side
            </NavButton>
            <NavButton
              variant="tab"
              width="0"
              selected={!!preview_four_facings}
              onClick={() => act('set_preview_four_facings', { value: 1 })}
            >
              Four Sides
            </NavButton>
          </NavStrip>
        </Stack.Item>
        <Stack.Item>
          <Stack align="center" fill>
            <Stack.Item>
              <Button
                icon="rotate-right"
                disabled={!!preview_four_facings}
                tooltip="Rotate"
                onClick={() => act('rotate_character_preview')}
              />
            </Stack.Item>
            <Stack.Item grow fontSize={1.2} minWidth={0}>
              {constantData ? (
                <Dropdown
                  fluid
                  noChevron
                  selected={preview_background}
                  options={constantData.preview_backgrounds}
                  onSelected={(bg) => act('set_preview_background', { bg })}
                />
              ) : (
                'Loading Backgrounds...'
              )}
            </Stack.Item>
            <Stack.Item>
              <Button
                icon="refresh"
                tooltip="Refresh"
                onClick={() => act('refresh_character_preview')}
              />
            </Stack.Item>
            <Stack.Item>
              <Button
                icon="maximize"
                tooltip="Change grid size"
                onClick={() => act('cycle_preview_size')}
              />
            </Stack.Item>
          </Stack>
        </Stack.Item>
        <Stack.Item>
          <Button
            fluid
            icon="venus-mars"
            tooltip="Preview how your character looks at rest, half-aroused, and fully aroused. This is a preview only setting and isn't saved."
            onClick={() => act('cycle_boner_preview')}
          >
            {preview_boner_state}
          </Button>
        </Stack.Item>
        <Stack.Item>
          <Headshot link={headshot_link} subtitle="Headshot" />
        </Stack.Item>
        <Stack.Item>
          <HeadshotLink
            action="headshot"
            link={headshot_link}
            description="Optional headshot image that will be shown to other players in the examine panel and chat."
          />
          <PrefRow.Field
            label="Artist"
            tooltip="Artist credit for your headshot; generally, a name or username."
            value={decodeHtmlEntities(headshot_artist_credit || '')}
            onCommit={(value) => act('headshot_artist_credit', { value })}
          />
          <PrefRow.Field
            label="Artist link"
            tooltip="Artist link for your headshot: website, portfolio, donation page, etc."
            value={headshot_artist_link}
            onCommit={(value) => act('headshot_artist_link', { value })}
          />
        </Stack.Item>
      </Stack>
    </Box>
  );
};

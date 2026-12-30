import { HeadshotButton } from 'pm/components';
import { useConstantPrefs } from 'pm/constant_data';
import { usePopupId } from 'pm/popups';
import type { AllPagesData } from 'pm/tabs/CharacterCreator/data';
import { useEffect } from 'react';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button, ByondUi, Dropdown, Stack } from 'tgui-core/components';

const PREVIEW_SIZE = '216px';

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
        <Stack.Item width={PREVIEW_SIZE} height={PREVIEW_SIZE}>
          {/* This needs to be turned off when there's a popup because otherwise it'll intersect */}
          {previewVisible ? (
            <ByondUi
              params={{
                id: character_preview_view,
                type: 'map',
              }}
              width={PREVIEW_SIZE}
              height={PREVIEW_SIZE}
            />
          ) : (
            <Box width={PREVIEW_SIZE} height={PREVIEW_SIZE} position="relative">
              {/* Stand in for preview */}
              <Box
                backgroundColor="black"
                position="absolute"
                width={PREVIEW_SIZE}
                height={PREVIEW_SIZE}
              />
              <Box position="absolute" top={6} left={6}>
                YCH
              </Box>
            </Box>
          )}
        </Stack.Item>
        <Stack.Item>
          <Stack align="center" fill>
            <Stack.Item>
              <Button
                icon="rotate-right"
                tooltip="Rotate"
                onClick={() => act('rotate_character_preview')}
              />
            </Stack.Item>
            <Stack.Item grow fontSize={1.2} minWidth={0}>
              {constantData ? (
                <Dropdown
                  fluid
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
          <Stack>
            <Stack.Item>
              <HeadshotButton
                action="headshot"
                link={headshot_link}
                subtitle="Headshot"
                tooltip="Optional headshot image that will be shown to other players in the examine panel and chat."
              />
            </Stack.Item>
            <Stack.Item grow minWidth={0}>
              <Box color="label">Artist</Box>
              <Button
                ellipsis
                fluid
                tooltip="Artist credit for your headshot; generally, a name or username."
                onClick={() => act('headshot_artist_credit')}
              >
                {headshot_artist_credit || 'None'}
              </Button>
              <Box color="label" mt={0.5}>
                Artist link
              </Box>
              <Button
                ellipsis
                fluid
                tooltip="Artist link for your headshot: website, portfolio, donation page, etc."
                onClick={() => act('headshot_artist_link')}
              >
                {headshot_artist_link || 'None'}
              </Button>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      </Stack>
    </Box>
  );
};

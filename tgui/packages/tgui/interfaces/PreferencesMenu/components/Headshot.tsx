import { useBackendStrict } from 'tgui/backend';
import { Box, Stack } from 'tgui-core/components';
import { PrefRow } from './PrefRow';

const MAX_LINK_LENGTH = 2048;

type HeadshotProps = {
  link: string | null;
  subtitle: string;
};

/**
 * This is effectively a home-rolled {@link https://tgstation.github.io/tgui-core/?path=/docs/components-imagebutton--docs | ImageButton}, but:
 * 1. It is hardcoded to be 100px x 100px
 * 2. It is made to fit a little better in our margins
 * 3. ImageButton cannot disable pixelated rendering, but we actually want anti-aliasing
 */
export const Headshot = (props: HeadshotProps) => {
  const { link, subtitle } = props;

  return (
    <Box className="PreferencesMenu__Headshot">
      <Stack align="center" vertical>
        {link ? (
          <Stack.Item width="100px" height="100px">
            <img src={link} width="100%" height="100%" />
          </Stack.Item>
        ) : (
          <Stack.Item
            width="100px"
            height="100px"
            backgroundColor="black"
            textColor="grey"
            fontSize={3}
          >
            <Stack fill align="center" justify="center">
              <Stack.Item>?</Stack.Item>
            </Stack>
          </Stack.Item>
        )}
        <Stack.Item fontSize={0.9}>{subtitle}</Stack.Item>
      </Stack>
    </Box>
  );
};

type HeadshotLinkProps = {
  action: string;
  link: string | null;
  description: string;
};

export const HeadshotLink = (props: HeadshotLinkProps) => {
  const { action, link, description } = props;
  const { act } = useBackendStrict();

  return (
    <PrefRow.Field
      label="Link"
      tooltip={
        <>
          <Box>{description}</Box>
          <Box>
            Please use a relatively SFW image of the head and shoulder area to
            maintain immersion level. Lastly,{' '}
            <b>
              do not use a real life photo or use any image that is less than
              serious.
            </b>
          </Box>
          <Box>
            Ensure that it's a direct image link that opens properly in a
            browser. The photo will be downsized to 325x325 pixels, so the more
            square the photo, the better it will look.
          </Box>
          <Box>Hosts: gyazo, lensdump, imgbox, catbox, file garden.</Box>
          <Box>Leave blank to clear.</Box>
        </>
      }
      tooltipPosition="left"
      value={link}
      maxLength={MAX_LINK_LENGTH}
      onCommit={(value) => act(action, { value })}
    />
  );
};

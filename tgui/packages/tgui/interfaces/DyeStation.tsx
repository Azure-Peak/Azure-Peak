import { useBackendStrict } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import { Box, Button, Image, Stack } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

type Data = {
  activecolor: string;
  activecolor_detail: string;
  activecolor_altdetail: string;
  inserted: string | null;
  show_activecolor: BooleanLike;
  show_activecolor_detail: BooleanLike;
  show_activecolor_altdetail: BooleanLike;
  preview: string;
};

export const DyeStation = () => {
  const { data } = useBackendStrict<Data>();
  const { inserted } = data;

  return (
    <Window height={600} width={600}>
      <Window.Content>
        {inserted ? <DyeStationContent /> : <Box>No item inserted.</Box>}
      </Window.Content>
    </Window>
  );
};

const DyeStationContent = () => {
  const { act, data } = useBackendStrict<Data>();
  const {
    activecolor,
    activecolor_altdetail,
    activecolor_detail,
    inserted,
    show_activecolor,
    show_activecolor_altdetail,
    show_activecolor_detail,
    preview,
  } = data;

  return (
    <Stack align="center" vertical>
      <Stack.Item>
        <Image
          src={`${preview}?q=${encodeURIComponent(`${activecolor}${activecolor_detail}${activecolor_altdetail}${inserted}`)}`}
          width={16}
          height={16}
        />
      </Stack.Item>
      <Stack.Item fontSize={1.2}>{inserted}</Stack.Item>
      {show_activecolor ? (
        <Stack.Item>
          <Stack align="center">
            <Stack.Item>Color:</Stack.Item>
            <Stack.Item>
              <Button
                onClick={() => act('select')}
                backgroundColor={activecolor}
                width={4}
                height={1}
              />
            </Stack.Item>
            <Stack.Item>
              <Button icon="paintbrush" onClick={() => act('paint_primary')}>
                Apply
              </Button>
            </Stack.Item>
            <Stack.Item>
              <Button icon="x" onClick={() => act('clear_primary')}>
                Clear
              </Button>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      ) : null}
      {show_activecolor_detail ? (
        <Stack.Item>
          <Stack align="center">
            <Stack.Item>Detail Color:</Stack.Item>
            <Stack.Item>
              <Button
                onClick={() => act('select_detail')}
                backgroundColor={activecolor_detail}
                width={4}
                height={1}
              />
            </Stack.Item>
            <Stack.Item>
              <Button icon="paintbrush" onClick={() => act('paint_detail')}>
                Apply
              </Button>
            </Stack.Item>
            <Stack.Item>
              <Button icon="x" onClick={() => act('clear_detail')}>
                Clear
              </Button>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      ) : null}
      {show_activecolor_altdetail ? (
        <Stack.Item>
          <Stack align="center">
            <Stack.Item>Alt. Detail Color:</Stack.Item>
            <Stack.Item>
              <Button
                onClick={() => act('select_altdetail')}
                backgroundColor={activecolor_altdetail}
                width={4}
                height={1}
              />
            </Stack.Item>
            <Stack.Item>
              <Button icon="paintbrush" onClick={() => act('paint_altdetail')}>
                Apply
              </Button>
            </Stack.Item>
            <Stack.Item>
              <Button icon="x" onClick={() => act('clear_altdetail')}>
                Clear
              </Button>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      ) : null}
      <Stack.Item>
        <Button
          icon="paintbrush"
          fontSize={1.2}
          onClick={() => act('paint_all')}
        >
          Apply All
        </Button>
      </Stack.Item>
      <Stack.Item>
        <Button icon="x" fontSize={1.2} onClick={() => act('clear_all')}>
          Clear All
        </Button>
      </Stack.Item>
      <Stack.Item>
        <Button icon="eject" fontSize={1.5} onClick={() => act('eject')}>
          Eject Item
        </Button>
      </Stack.Item>
    </Stack>
  );
};

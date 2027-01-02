import {
  KindTitle,
  LabeledGridList,
  LabeledListLikeTooltip,
  PrefRow,
} from 'pm/components';
import { useConstantPrefs } from 'pm/constant_data';
import {
  SubtabDescriptorsDownstream,
  SubtabDescriptorsOtherInfoDownstream,
  SubtabDescriptorsOtherInfoListDownstream,
} from 'pm/downstream/tabs/CharacterCreator/subtabs/Descriptors';
import type { ReactNode } from 'react';
import { resolveAsset } from 'tgui/assets';
import { useBackendStrict } from 'tgui/backend';
import { LoadingScreen } from 'tgui/interfaces/common/LoadingScreen';
import { Box, Button, Image, Section, Stack } from 'tgui-core/components';
import type { CustomDescriptor, DescriptorData } from '../data';

const GALLERY_SIZE = 3;

export const SubtabDescriptors = () => {
  const { act, data } = useBackendStrict<DescriptorData>();
  const { img_gallery, nsfw_img_gallery } = data;

  return (
    <Section
      fill
      scrollable
      className="PreferencesMenu__Section__NoChildPadding"
    >
      <Stack vertical>
        <Stack.Item>
          <Box className="PreferencesMenu__Descriptors">
            <MechanicalDescriptions />
            <Box className="PreferencesMenu__Descriptors__Column">
              <OtherInfo />
              <Gallery
                title="Image Gallery"
                tooltip={
                  <>
                    <Box>
                      Please use a relatively SFW image <b>of your character</b>{' '}
                      to maintain immersion level. Lastly,{' '}
                      <b>
                        do not use a real life photo or use any image that is
                        less than serious.
                      </b>
                    </Box>
                    <GalleryHelp />
                  </>
                }
                list={img_gallery}
                onAdd={(value) => act('add_img_gallery', { value })}
                onClear={() => act('clear_img_gallery')}
                onSet={(index, value) =>
                  act('set_img_gallery', { index, value })
                }
              />
              <Gallery
                title="NSFW Gallery"
                explicit
                tooltip={
                  <>
                    <Box>
                      Please use an explicit image <b>of your character</b> only
                      when it fits the character and server rules.
                    </Box>
                    <GalleryHelp />
                  </>
                }
                list={nsfw_img_gallery}
                onAdd={(value) => act('add_nsfw_img_gallery', { value })}
                onClear={() => act('clear_nsfw_img_gallery')}
                onSet={(index, value) =>
                  act('set_nsfw_img_gallery', { index, value })
                }
              />
              <ExtraImages />
            </Box>
          </Box>
        </Stack.Item>
        <SubtabDescriptorsDownstream />
      </Stack>
    </Section>
  );
};

const MechanicalDescriptions = () => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<DescriptorData>();
  const { descriptors, descriptors_custom } = data;

  if (!constantData) {
    return (
      <Section title="Mechanical Descriptions">
        <LoadingScreen label="Loading descriptors..." />
      </Section>
    );
  }

  const { descriptors: constantDescriptors, descriptor_choices } = constantData;

  return (
    <Section title="Mechanical Descriptions">
      {descriptors.map((desc) => (
        <PrefRow.Dropdown
          key={desc.type}
          label={desc.name}
          displayText={constantDescriptors[desc.selected].name}
          options={descriptor_choices[desc.type].descriptors.map((type) => ({
            displayText: constantDescriptors[type].name,
            value: type,
          }))}
          selected={desc.selected}
          onSelected={(val) =>
            act('set_descriptor', {
              descriptor_choice: desc.type,
              mob_descriptor: val,
            })
          }
        />
      ))}
      <Box className="PreferencesMenu__Descriptors__Rules">
        <b>Custom descriptor rules:</b>
        <br />
        No immersion breaking words. No overtly sexual descriptors. Look at the
        pre-written descriptors for examples of what is acceptable.
      </Box>
      {descriptors_custom.map((desc) => (
        <CustomDescriptorRow key={desc.index} descriptor={desc} />
      ))}
      <Button
        className="PreferencesMenu__LinkButton"
        icon="print"
        onClick={() => act('print_descriptor_setup')}
      >
        Print Descriptor Setup to Chat
      </Button>
    </Section>
  );
};

const CustomDescriptorRow = (props: { descriptor: CustomDescriptor }) => {
  const { article_only, content, index, name, prefix_display } =
    props.descriptor;
  const { act } = useBackendStrict();
  const [constantData] = useConstantPrefs();
  const prefixes =
    constantData?.feature_options[
      article_only ? 'descriptor_article' : 'descriptor_prefix'
    ] ?? [];

  return (
    <>
      {prefix_display !== null ? (
        <PrefRow.Dropdown
          label={name}
          options={prefixes}
          selected={prefix_display}
          onSelected={(value) =>
            act('custom_descriptor_prefix', { index, value })
          }
        />
      ) : (
        <PrefRow label={name} />
      )}
      <PrefRow.Field
        className="PreferencesMenu__Row--indented"
        value={content}
        placeholder="Unset"
        maxLength={32}
        onCommit={(value) => act('custom_descriptor_content', { index, value })}
      />
    </>
  );
};

const OtherInfo = () => {
  const { act, data } = useBackendStrict<DescriptorData>();
  const { examine_theme, ooc_extra, song_artist, song_title } = data;

  return (
    <Section title="Other Info">
      <PrefRow.Pick
        label="Examine Theme"
        tooltip="Choose the theme others see on your examine panel."
        value={examine_theme}
        onClick={() => act('themes')}
      />
      <PrefRow.Field
        label="Song URL"
        tooltip={
          <>
            <Box>
              Add a link from a suitable host (catbox, etc) to an mp3 to embed
              in your flavor text.
            </Box>
            <Box>
              If the song doesn't play properly, ensure that it's a direct link
              that opens properly in a browser.
            </Box>
            <Box>Leave blank to clear your current song.</Box>
            <Box color="bad">Abuse of this will get you banned.</Box>
          </>
        }
        value={ooc_extra}
        placeholder="No URL Set"
        onCommit={(value) => act('ooc_extra', { value })}
      />
      <PrefRow.Field
        label="Song Title"
        value={song_title}
        maxLength={60}
        onCommit={(value) => act('change_title', { value })}
      />
      <PrefRow.Field
        label="Song Artist"
        value={song_artist}
        placeholder="No One"
        onCommit={(value) => act('change_artist', { value })}
      />
      <LabeledGridList>
        <SubtabDescriptorsOtherInfoListDownstream />
      </LabeledGridList>
      <SubtabDescriptorsOtherInfoDownstream />
    </Section>
  );
};

const LinkHelp = () => (
  <>
    <Box>
      If the photo doesn't show up properly in-game, ensure that it's a direct
      image link that opens properly in a browser.
    </Box>
    <Box>Hosts: gyazo, lensdump, imgbox, catbox, file garden.</Box>
    <Box>Leave blank to clear.</Box>
  </>
);

const GalleryHelp = () => (
  <>
    <Box>
      Keep in mind that all three images are displayed next to each other and
      justified to fill a horizontal rectangle. As such, vertical images work
      best.
    </Box>
    <LinkHelp />
  </>
);

type GalleryProps = {
  title: string;
  explicit?: boolean;
  tooltip: ReactNode;
  list: string[];
  onAdd: (value: string) => void;
  onClear: () => void;
  onSet: (index: number, value: string) => void;
};

const Gallery = (props: GalleryProps) => {
  const { title, explicit, tooltip, list, onAdd, onClear, onSet } = props;

  return (
    <Section
      title={
        <LabeledListLikeTooltip tooltip={tooltip}>
          {explicit ? (
            <KindTitle kind="explicit">{title}</KindTitle>
          ) : (
            title
          )}
        </LabeledListLikeTooltip>
      }
      buttons={
        <Button.Confirm
          disabled={!list.length}
          width="6em"
          textAlign="center"
          onClick={onClear}
        >
          Clear
        </Button.Confirm>
      }
    >
      {Array.from({ length: GALLERY_SIZE }, (_, i) => (
        <PrefRow.Field
          key={i}
          label={`Image ${i + 1}`}
          value={list[i] ?? null}
          placeholder="Add Image"
          onCommit={(value) =>
            i < list.length ? onSet(i + 1, value) : onAdd(value)
          }
        />
      ))}
    </Section>
  );
};

const ExtraImages = () => {
  const { act, data } = useBackendStrict<DescriptorData>();
  const { ooc_extra_img, nsfw_ooc_extra_img } = data;

  return (
    <Section title="Extra Images">
      <ExtraImage
        label="OOC Extra Image"
        description="Add a link to an image/gif that will be displayed beneath your flavortext."
        value={ooc_extra_img}
        onCommit={(value) => act('ooc_extra_img', { value })}
      />
      <ExtraImage
        label="NSFW OOC Extra Image"
        explicit
        description="Add a link to an explicit image/gif that will be displayed beneath your NSFW flavortext."
        value={nsfw_ooc_extra_img}
        onCommit={(value) => act('nsfw_ooc_extra_img', { value })}
      />
    </Section>
  );
};

type ExtraImageProps = {
  label: string;
  explicit?: boolean;
  description: string;
  value: string | null;
  onCommit: (value: string) => void;
};

const ExtraImage = (props: ExtraImageProps) => {
  const { label, explicit, description, value, onCommit } = props;

  return (
    <Box className="PreferencesMenu__Descriptors__Extra">
      <Box className="PreferencesMenu__Descriptors__Thumbnail">
        {value ? (
          <Image width="100%" height="100%" src={resolveAsset(value)} />
        ) : null}
      </Box>
      <Box minWidth={0}>
        <LabeledListLikeTooltip
          tooltip={
            <>
              <Box>{description}</Box>
              <Box>
                The image will be constrained by width but have limitless
                height.
              </Box>
              <LinkHelp />
              <Box color="bad">Abuse of this will get you banned.</Box>
            </>
          }
        >
          {explicit ? (
            <KindTitle kind="explicit">{label}</KindTitle>
          ) : (
            label
          )}
        </LabeledListLikeTooltip>
        <PrefRow.Field value={value} placeholder="Unset" onCommit={onCommit} />
      </Box>
    </Box>
  );
};

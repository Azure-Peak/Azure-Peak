import { useEffect, useMemo, useState } from 'react';
import { resolveAsset } from 'tgui/assets';
import { useBackend } from 'tgui/backend';
import { Box, Button, Image, Section, Stack } from 'tgui-core/components';
import type { ExaminePanelData } from './data';

export const FlavorTextPage = () => {
  const { data } = useBackend<ExaminePanelData>();
  const {
    flavor_text,
    flavor_text_nsfw,
    ooc_notes,
    ooc_notes_nsfw,
    headshot,
    artist_credit,
    artist_link,
    is_naked,
    ooc_extra_image,
    nsfw_ooc_extra_image,
    textured_flavortext,
    textured_ooc_notes,
  } = data;
  const [oocNotesIndex, setOocNotesIndex] = useState('SFW');
  const [flavorTextIndex, setFlavorTextIndex] = useState('SFW');
  const canViewNsfwFlavorText = is_naked && !!flavor_text_nsfw;

  useEffect(() => {
    if (flavorTextIndex === 'NSFW' && !canViewNsfwFlavorText) {
      setFlavorTextIndex('SFW');
    }
  }, [canViewNsfwFlavorText, flavorTextIndex]);

  const flavorHTML = useMemo(
    () => ({
      __html: `<span className='Chat'>${flavor_text}</span>`,
    }),
    [flavor_text],
  );

  const nsfwHTML = useMemo(
    () => ({
      __html: `<span className='Chat'>${flavor_text_nsfw}</span>`,
    }),
    [flavor_text_nsfw],
  );

  const oocHTML = useMemo(
    () => ({
      __html: `<span className='Chat'>${ooc_notes}</span>`,
    }),
    [ooc_notes],
  );

  const oocnsfwHTML = useMemo(
    () => ({
      __html: `<span className='Chat'>${ooc_notes_nsfw}</span>`,
    }),
    [ooc_notes_nsfw],
  );

  return (
    <Stack fill>
      <Stack fill vertical>
        <Stack.Item align="center">
          <img
            src={resolveAsset(headshot)}
            width="350px"
            height="350px"
            style={{ background: 'var(--p-sheet)' }}
          />
        </Stack.Item>
        <Stack.Item align="center">
          {artist_credit &&
            (artist_link ? (
              <a href={artist_link}>
                <Button tooltip={artist_link} width="350px">
                  Headshot by {artist_credit}
                </Button>
              </a>
            ) : (
              <Button width="350px">Headshot by {artist_credit}</Button>
            ))}
        </Stack.Item>
        <Stack.Item grow>
          <Stack fill>
            <Stack.Item grow width="300px">
              <Section
                scrollable
                fill
                className={textured_ooc_notes ? 'Section--textured' : undefined}
                title="OOC Notes"
                preserveWhitespace
                buttons={
                  <>
                    <Button
                      selected={oocNotesIndex === 'SFW'}
                      bold={oocNotesIndex === 'SFW'}
                      onClick={() => setOocNotesIndex('SFW')}
                      textAlign="center"
                      minWidth="60px"
                    >
                      SFW
                    </Button>
                    <Button
                      selected={oocNotesIndex === 'NSFW'}
                      disabled={!ooc_notes_nsfw}
                      bold={oocNotesIndex === 'NSFW'}
                      onClick={() => setOocNotesIndex('NSFW')}
                      textAlign="center"
                      minWidth="60px"
                    >
                      NSFW
                    </Button>
                  </>
                }
              >
                {oocNotesIndex === 'SFW' && (
                  <Box
                    className="ExaminePanel__Prose"
                    // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
                    dangerouslySetInnerHTML={oocHTML}
                  />
                )}
                {oocNotesIndex === 'NSFW' && (
                  <Box
                    className="ExaminePanel__Prose"
                    // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
                    dangerouslySetInnerHTML={oocnsfwHTML}
                  />
                )}
              </Section>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      </Stack>
      <Stack.Item grow>
        <Section
          scrollable
          fill
          className={textured_flavortext ? 'Section--textured' : undefined}
          preserveWhitespace
          title="Flavor Text"
          buttons={
            <>
              <Button
                selected={flavorTextIndex === 'SFW'}
                bold={flavorTextIndex === 'SFW'}
                onClick={() => setFlavorTextIndex('SFW')}
                textAlign="center"
                width="60px"
              >
                SFW
              </Button>
              <Button
                selected={flavorTextIndex === 'NSFW'}
                disabled={!canViewNsfwFlavorText}
                bold={flavorTextIndex === 'NSFW'}
                onClick={() => setFlavorTextIndex('NSFW')}
                textAlign="center"
                width="60px"
              >
                NSFW
              </Button>
            </>
          }
        >
          {flavorTextIndex === 'SFW' && (
            <>
              <Box
                className="ExaminePanel__Prose"
                // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
                dangerouslySetInnerHTML={flavorHTML}
              />
              {ooc_extra_image && (
                <Box mt={1} textAlign="center">
                  <Image maxWidth="100%" src={resolveAsset(ooc_extra_image)} />
                </Box>
              )}
            </>
          )}
          {flavorTextIndex === 'NSFW' && (
            <>
              <Box
                className="ExaminePanel__Prose"
                // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
                dangerouslySetInnerHTML={nsfwHTML}
              />
              {canViewNsfwFlavorText && nsfw_ooc_extra_image && (
                <Box mt={1} textAlign="center">
                  <Image
                    maxWidth="100%"
                    src={resolveAsset(nsfw_ooc_extra_image)}
                  />
                </Box>
              )}
            </>
          )}
        </Section>
      </Stack.Item>
    </Stack>
  );
};

export const ImageGalleryPage = () => {
  const { data } = useBackend<ExaminePanelData>();
  const { img_gallery, nsfw_img_gallery, is_naked } = data;
  const [galleryIndex, setGalleryIndex] = useState('SFW');
  const canViewNsfwGallery = is_naked && nsfw_img_gallery.length > 0;

  useEffect(() => {
    if (galleryIndex === 'NSFW' && !canViewNsfwGallery) {
      setGalleryIndex('SFW');
    }
  }, [canViewNsfwGallery, galleryIndex]);

  const activeGallery =
    galleryIndex === 'NSFW' && canViewNsfwGallery
      ? nsfw_img_gallery
      : img_gallery;

  return (
    <Section
      fill
      scrollable
      title="Image Gallery"
      buttons={
        <>
          <Button
            selected={galleryIndex === 'SFW'}
            bold={galleryIndex === 'SFW'}
            onClick={() => setGalleryIndex('SFW')}
            textAlign="center"
            width="60px"
          >
            SFW
          </Button>
          <Button
            selected={galleryIndex === 'NSFW'}
            disabled={!canViewNsfwGallery}
            bold={galleryIndex === 'NSFW'}
            onClick={() => setGalleryIndex('NSFW')}
            textAlign="center"
            width="60px"
          >
            NSFW
          </Button>
        </>
      }
    >
      <Stack fill justify="space-evenly">
        {activeGallery.length
          ? activeGallery.map((val) => (
              <Stack.Item grow key={val}>
                <Section align="center">
                  <Image
                    maxHeight="100%"
                    maxWidth="100%"
                    src={resolveAsset(val)}
                  />
                </Section>
              </Stack.Item>
            ))
          : 'No images in this gallery!'}
      </Stack>
    </Section>
  );
};

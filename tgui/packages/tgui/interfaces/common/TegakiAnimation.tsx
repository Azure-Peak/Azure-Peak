// [NEW-DAWN-EDIT] - FONTS
// import { type ReactNode, useEffect, useState } from 'react'; // NEW-DAWN-EDIT - ORIGINAL
import { Children, type ReactNode, useEffect, useState } from 'react';
// [/NEW-DAWN-EDIT]
import {
  createBundle,
  type TegakiBundle,
  TegakiRenderer,
  type TegakiRendererProps,
} from 'tegaki/react';
import { Box, Stack } from 'tgui-core/components';

const getFont = async () => {
  try {
    const glyphData = await fetch('parisienne_data.json').then((r) => r.json());

    return createBundle({
      family: 'Parisienne',
      fontUrl: 'parisienne.ttf',
      glyphData,
      unitsPerEm: 2048,
      ascender: 1875,
      descender: -915,
    });
  } catch {
    return null;
  }
};

export type TegakiAnimationProps = { height: number } & Pick<
  TegakiRendererProps,
  'time' | 'children' | 'style'
>;

// [NEW-DAWN-ADD] - FONTS
const hasCyrillic = (children: ReactNode) =>
  /[\u0400-\u04FF]/.test(Children.toArray(children).join(''));
// [/NEW-DAWN-ADD]

export const TegakiAnimation = (props: TegakiAnimationProps) => {
  const { height } = props;
  const [font, setFont] = useState<undefined | null | TegakiBundle>(undefined);

  useEffect(() => {
    (async () => {
      setFont(await getFont());
    })();
  }, []);

  let inner: ReactNode;
  if (font === undefined) {
    inner = null;
    // [NEW-DAWN-EDIT] - FONTS
    // } else if (font === null) { // NEW-DAWN-EDIT - ORIGINAL
  } else if (font === null || hasCyrillic(props.children)) {
    // [/NEW-DAWN-EDIT]
    inner = (
      <Box
        // [NEW-DAWN-EDIT] - FONTS
        // fontFamily="MedievalSharp" // NEW-DAWN-EDIT - ORIGINAL
        fontFamily="New Dawn Title"
        // [/NEW-DAWN-EDIT]
        style={{
          animation: 'fadeIn 5s',
          ...props.style,
        }}
      >
        {props.children}
      </Box>
    );
  } else {
    inner = <TegakiRenderer font={font} {...props} />;
  }

  return (
    <Stack height={height} align="center" justify="center">
      <Stack.Item>{inner}</Stack.Item>
    </Stack>
  );
};

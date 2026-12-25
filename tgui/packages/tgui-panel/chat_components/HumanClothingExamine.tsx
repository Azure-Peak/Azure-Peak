import type { ReactNode } from 'react';
import React, { isValidElement, useEffect, useMemo, useRef } from 'react';
import { Box, Section, Stack, Tooltip } from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import { TooltipHTML } from './TooltipHTML';

type HumanClothingExamineProps = {
  clothes: string; // html_encode(json_encode(list))
  old: string;
};

// Vaguely sorted top-to-bottom, left-to-right
// top left origin
const POSITION_LIST: Record<string, [number | string, number | string]> = {
  // row 0
  wear_mask: ['16px', '16px'],
  head: ['48px', '16px'],
  mouth: ['80px', '16px'],
  // row 1
  backl: ['16px', '48px'],
  cloak: ['48px', '48px'],
  backr: ['80px', '48px'],
  // row 2
  wear_neck: ['16px', '80px'],
  wear_armor: ['48px', '80px'],
  wear_wrists: ['80px', '80px'],
  // row 3
  wear_ring: ['16px', '112px'],
  wear_shirt: ['48px', '112px'],
  gloves: ['80px', '112px'],
  // row 4
  beltl: ['16px', '144px'],
  belt: ['48px', '144px'],
  beltr: ['80px', '144px'],
  // row 5
  wear_pants: ['32px', '176px'],
  shoes: ['64px', '176px'],

  // special
  ward: [`${32 * 3 + 192 / 2}px`, '0px'],
  held1: [`${32 * 3 + 128}px`, '144px'],
  held2: [`${32 * 3 + 64}px`, '144px'],
  held3: [`${32 * 3 + 128}px`, '112px'],
  held4: [`${32 * 3 + 64}px`, '112px'],

  forensics: [`${32 * 3 + 128}px`, '176px'],
  glasses: [`${32 * 3 + 192 / 2}px`, '48px'],
  ears: [`${32 * 3 + 192 / 2}px`, '16px'],

  s_store: [`${32 * 3 + 192 / 2}px`, '144px'],
  handcuffed: [`${32 * 3 + 192 / 2}px`, '176px'],
  legcuffed: [`${32 * 3 + 192 / 2}px`, '176px'],
};

type ClothingData = {
  id: string;
  text: string;
};

const parseTooltips = (text: string) => {
  const parsed = new DOMParser().parseFromString(text, 'text/html');
  const tooltips: Node[] = [];

  const copyFlattened = (node: Node): Node[] => {
    if (node.nodeType !== Node.ELEMENT_NODE) {
      return [node.cloneNode(true)];
    }

    const element = node as Element;
    const component = element.getAttribute('data-component');

    if (component === 'Tooltip' || component === 'TooltipHTML') {
      const result = Array.from(element.childNodes).flatMap(copyFlattened);

      if (component === 'Tooltip') {
        const content = element.getAttribute('data-content')!;
        tooltips.push(document.createTextNode(content));
      } else {
        const html = element.getAttribute('data-html')!;
        const tooltipDoc = new DOMParser().parseFromString(html, 'text/html');
        tooltips.push(
          ...Array.from(tooltipDoc.body.childNodes).flatMap(copyFlattened),
        );
      }

      return result;
    }

    // Keep this element and attributes while flattening any tooltip components inside
    const clone = element.cloneNode(false) as Element;
    for (const child of Array.from(element.childNodes)) {
      for (const copiedChild of copyFlattened(child)) {
        clone.appendChild(copiedChild);
      }
    }

    return [clone];
  };

  return [Array.from(parsed.body.childNodes).flatMap(copyFlattened), tooltips];
};

const TooltipContent = (props: { c: ClothingData }): ReactNode => {
  const mainRef = useRef<HTMLDivElement>(null);
  const { c } = props;
  const { text } = c;

  useEffect(() => {
    const main = mainRef.current;
    if (!main) {
      return;
    }

    const [body, tooltips] = parseTooltips(text);

    main.replaceChildren(...body, document.createElement('br'), ...tooltips);
  }, [text]);

  return (
    <Box>
      <div ref={mainRef} />
    </Box>
  );
};

const supportedComponents: Record<string, React.ComponentType<any>> = {
  Tooltip,
  TooltipHTML,
};

const renderNode = (node: Node, key: string): React.ReactNode => {
  if (node.nodeType === Node.TEXT_NODE) {
    return node.textContent;
  }

  if (node.nodeType !== Node.ELEMENT_NODE) {
    return null;
  }

  const element = node as Element;
  const children = Array.from(element.childNodes).map((child, i) =>
    renderNode(child, `${key}.${i}`),
  );

  if (element.hasAttribute('data-component')) {
    const name = element.getAttribute('data-component')!;
    const Component = supportedComponents[name];

    if (!Component) {
      return (
        <div key={key}>
          -- invalid data component '{name}'; contact a coder.
        </div>
      );
    }

    const props: Record<string, unknown> = {};
    for (const attr of element.attributes) {
      if (!attr.name.startsWith('data-') || attr.name === 'data-component') {
        continue;
      }

      const propName = attr.name
        .slice('data-'.length)
        .replace(/-([a-z])/g, (_, letter: string) => letter.toUpperCase());
      const value = attr.value;
      props[propName] = value;
    }

    if (children.length !== 1) {
      throw new Error(
        `${children.length} children inside one tooltip is not supported!`,
      );
    }

    console.log(isValidElement(children[0]));

    return (
      <Component key={key} {...props}>
        {children[0]}
      </Component>
    );
  }

  // DOM attributes like "class" need React-compatible names.
  const props: Record<string, unknown> = { key };
  for (const attr of Array.from(element.attributes)) {
    const propName =
      attr.name === 'class'
        ? 'className'
        : attr.name === 'for'
          ? 'htmlFor'
          : attr.name;

    props[propName] = attr.value;
  }

  return React.createElement(element.tagName.toLowerCase(), props, ...children);
};

const ClassicEntry = (props: { c: ClothingData }) => {
  const { c } = props;
  if (!c.text) {
    return null;
  }

  const content = useMemo(() => {
    const doc = new DOMParser().parseFromString(c.text, 'text/html');

    return Array.from(doc.body.childNodes).map((node, i) =>
      renderNode(node, `${i}`),
    );
  }, [c.text]);

  return <div>{content}</div>;
};

export const HumanClothingExamine = (props: HumanClothingExamineProps) => {
  const { clothes, old } = props;
  if (!clothes) {
    return null;
  }

  const clothesParsed: ClothingData[] = JSON.parse(clothes);

  if (old === '1') {
    return (
      <Section>
        {clothesParsed.map((c) => (
          <ClassicEntry key={c.id} c={c} />
        ))}
      </Section>
    );
  }

  return (
    <Stack>
      <Stack.Item>
        <Box width={`${192 + 32 * 3}px`} height="192px" position="relative">
          <InventoryGrid />
          <Box
            className={classes(['chat192x192', 'gargoyle'])}
            position="absolute"
            left={`${32 * 3}px`}
          />
          {clothesParsed.map((c) => {
            let position = POSITION_LIST[c.id];
            if (!position) {
              position = [0, 0];
            }

            if (!c.text) {
              return null;
            }

            return (
              <Tooltip key={c.id} content={<TooltipContent c={c} />}>
                <Box
                  position="absolute"
                  left={position[0]}
                  top={position[1]}
                  style={{ transform: 'translate(-50%, -50%)' }}
                >
                  <Box
                    data-meow={c.id}
                    className={classes([
                      'chat32x32',
                      c.id === 'ward' ? 'ui-defdelay0' : 'ui-hand_active',
                    ])}
                  />
                </Box>
              </Tooltip>
            );
          })}
        </Box>
      </Stack.Item>
      <Stack.Item grow fontSize={1}>
        <Section title="Equipment" fill scrollable>
          {clothesParsed.map((c) => (
            <ClassicEntry key={c.id} c={c} />
          ))}
        </Section>
      </Stack.Item>
    </Stack>
  );
};

export const InventoryGrid = () => {
  return (
    <>
      {/* row 0 */}
      <Box
        className={classes(['chat32x32', 'ui-mask'])}
        position="absolute"
        left="0"
        top="0"
      />
      <Box
        className={classes(['chat32x32', 'ui-head'])}
        position="absolute"
        left="32px"
        top="0"
      />
      <Box
        className={classes(['chat32x32', 'ui-mouth'])}
        position="absolute"
        left="64px"
        top="0"
      />
      {/* row 1 */}
      <Box
        className={classes(['chat32x32', 'ui-back'])}
        position="absolute"
        left="0"
        top="32px"
      />
      <Box
        className={classes(['chat32x32', 'ui-cloak'])}
        position="absolute"
        left="32px"
        top="32px"
      />
      <Box
        className={classes(['chat32x32', 'ui-back'])}
        position="absolute"
        left="64px"
        top="32px"
      />
      {/* row 2 */}
      <Box
        className={classes(['chat32x32', 'ui-neck'])}
        position="absolute"
        left="0"
        top="64px"
      />
      <Box
        className={classes(['chat32x32', 'ui-armor'])}
        position="absolute"
        left="32px"
        top="64px"
      />
      <Box
        className={classes(['chat32x32', 'ui-wrist'])}
        position="absolute"
        left="64px"
        top="64px"
      />
      {/* row 3 */}
      <Box
        className={classes(['chat32x32', 'ui-ring'])}
        position="absolute"
        left="0"
        top="96px"
      />
      <Box
        className={classes(['chat32x32', 'ui-shirt'])}
        position="absolute"
        left="32px"
        top="96px"
      />
      <Box
        className={classes(['chat32x32', 'ui-gloves'])}
        position="absolute"
        left="64px"
        top="96px"
      />
      {/* row 3 */}
      <Box
        className={classes(['chat32x32', 'ui-hip'])}
        position="absolute"
        left="0"
        top="128px"
      />
      <Box
        className={classes(['chat32x32', 'ui-belt'])}
        position="absolute"
        left="32px"
        top="128px"
      />
      <Box
        className={classes(['chat32x32', 'ui-hip'])}
        position="absolute"
        left="64px"
        top="128px"
      />
      {/* row 4 */}
      <Box
        className={classes(['chat32x32', 'ui-pants'])}
        position="absolute"
        left="16px"
        top="160px"
      />
      <Box
        className={classes(['chat32x32', 'ui-shoes'])}
        position="absolute"
        left="48px"
        top="160px"
      />
    </>
  );
};

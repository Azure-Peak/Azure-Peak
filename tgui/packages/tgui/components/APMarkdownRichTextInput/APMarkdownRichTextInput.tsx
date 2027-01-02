import {
  ProseMirror,
  ProseMirrorDoc,
  reactKeys,
  useEditorState,
} from '@handlewithcare/react-prosemirror';
import { baseKeymap } from 'prosemirror-commands';
import { history } from 'prosemirror-history';
import { keymap } from 'prosemirror-keymap';
import { EditorState } from 'prosemirror-state';
import { type SyntheticEvent, useEffect, useState } from 'react';
import { Box, Button, TextArea } from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import {
  apmKeymap,
  markdownDecoratorPlugin,
  placeholderPlugin,
} from './commands';
import { createDoc, schema } from './schema';
import { SelectionWidget } from './Toolbar';

const stopPropagation = (event: SyntheticEvent) => event.stopPropagation();

export type APMarkdownRichTextInputProps = {
  value: string;
  onChange: (val: string) => void;
  onBlur?: (val: string) => void;
  maxLength?: number;
  placeholder?: string;
} & Pick<React.ComponentProps<typeof Box>, 'height' | 'width' | 'className'>;

export const APMarkdownRichTextInput = (
  props: APMarkdownRichTextInputProps,
) => {
  // State
  const [useLegacy, setUseLegacy] = useState(false);

  // Effects

  // Props
  const {
    value,
    onChange,
    onBlur,
    maxLength,
    placeholder,
    // Box props
    className,
    height,
    width,
  } = props;

  let inner;
  if (useLegacy) {
    inner = (
      <TextArea
        fluid
        height="100%"
        placeholder={placeholder}
        maxLength={maxLength}
        onChange={onChange}
        onBlur={onBlur}
        value={value}
      />
    );
  } else {
    inner = (
      <APMRTInner
        placeholder={placeholder}
        maxLength={maxLength}
        onChange={onChange}
        onBlur={onBlur}
        value={value}
      />
    );
  }

  return (
    <Box
      className={classes(['APMRT', className])}
      height={height}
      width={width}
      onKeyDown={stopPropagation}
      onKeyUp={stopPropagation}
    >
      <Button.Checkbox
        className="APMRT__UseLegacyButton"
        checked={useLegacy}
        selected={useLegacy}
        onClick={() => setUseLegacy((v) => !v)}
        tooltip="Legacy Input Mode"
        textAlign="center"
        width={2}
      />
      {inner}
    </Box>
  );
};

type APMRTInnerProps = {} & Pick<
  APMarkdownRichTextInputProps,
  'value' | 'onChange' | 'onBlur' | 'placeholder' | 'maxLength'
>;

const APMRTInner = (props: APMRTInnerProps) => {
  const { onChange, onBlur, value, maxLength, placeholder } = props;

  const [editorState, setEditorState] = useState(
    EditorState.create({
      doc: createDoc(value),
      schema,
      plugins: [
        reactKeys(),
        history(),
        placeholderPlugin(placeholder),
        markdownDecoratorPlugin(),
        apmKeymap,
        keymap(baseKeymap),
      ],
    }),
  );

  useEffect(() => {
    if (editorState.doc.textContent === value) {
      return;
    }

    const tr = editorState.tr;
    tr.replaceWith(0, tr.doc.content.size, createDoc(value).content);
    setEditorState((s) => s.apply(tr));
  }, [value]);

  return (
    <ProseMirror
      state={editorState}
      dispatchTransaction={(tr) => {
        if (tr.docChanged) {
          onChange(tr.doc.textContent);
        }
        setEditorState((s) => s.apply(tr));
      }}
    >
      <ProseMirrorDoc onBlur={() => onBlur?.(editorState.doc.textContent)} />
      <SelectionWidget />
      {maxLength ? <CharacterCounter max={maxLength} /> : null}
    </ProseMirror>
  );
};

const CharacterCounter = (props: { max: number }) => {
  const length = useEditorState().doc.textContent.length;
  return (
    <Box className="APMRT__CharacterCounter">
      {length} / {props.max}
    </Box>
  );
};

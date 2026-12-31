import { redo, undo } from 'prosemirror-history';
import { keymap } from 'prosemirror-keymap';
import type { Node } from 'prosemirror-model';
import { type Command, Plugin, TextSelection } from 'prosemirror-state';
import { Decoration, DecorationSet } from 'prosemirror-view';
import { parseDecorations } from './apm_parser';

export const wrapSelection = (left: string, rightArg?: string): Command => {
  return (state, dispatch) => {
    if (!dispatch) return true;

    const { from, to, $from, $to } = state.selection;
    const tr = state.tr;
    const selectedText = tr.doc.textBetween(from, to);
    const lenLeft = left.length;
    const right = rightArg || left;
    const lenRight = right.length || lenLeft;

    const alreadyWrapped =
      tr.doc.textBetween(from - lenLeft, from) === left &&
      tr.doc.textBetween(to, to + lenRight) === right;

    if (alreadyWrapped) {
      tr.deleteRange(from - lenLeft, to + lenRight).insertText(
        selectedText,
        from - lenLeft,
      );
      tr.setSelection(
        TextSelection.create(tr.doc, from - lenLeft, to - lenRight),
      );
      dispatch(tr);
      return true;
    }

    tr.insertText(left, from).insertText(right, to + lenRight);
    tr.setSelection(
      TextSelection.create(tr.doc, from + lenLeft, to + lenRight),
    );
    dispatch(tr);
    return true;
  };
};

export const colorSelection = (color: string): Command => {
  return (state, dispatch) => {
    if (!dispatch) return true;

    const { from, to } = state.selection;
    const tr = state.tr;

    tr.insertText('=-', to).insertText(`-=${color.substring(1)}`, from);
    tr.setSelection(TextSelection.create(tr.doc, from + 8, to + 8));
    dispatch(tr);
    return true;
  };
};

const insertHardBreak: Command = (state, dispatch) => {
  const text = state.schema.nodes.text;
  if (!text) return false;

  if (dispatch) {
    dispatch(state.tr.insertText('\n').scrollIntoView());
  }

  return true;
};

export const apmKeymap = keymap({
  Enter: insertHardBreak,
  'Ctrl-z': undo,
  'Ctrl-y': redo,
  // Custom stuff
  'Ctrl-b': wrapSelection('**'),
  'Ctrl-i': wrapSelection('*'),
  'Ctrl-t': wrapSelection('|'),
  'Ctrl-6': wrapSelection('^'),
});

export const placeholderPlugin = (placeholder?: string): Plugin => {
  return new Plugin({
    props: {
      decorations(state) {
        if (state.doc.content.size > 0) return null;

        const widget = document.createElement('span');
        widget.className = 'ProseMirror-placeholder';
        widget.textContent = placeholder || ' ';
        widget.setAttribute('aria-hidden', 'true');

        return DecorationSet.create(state.doc, [
          Decoration.widget(0, widget, { side: -1 }),
        ]);
      },
    },
  });
};

const createDecorationSet = (doc: Node, i: number): DecorationSet => {
  const textContent = doc.textContent;
  const decorations: Decoration[] = parseDecorations(textContent);

  parseDecorations(textContent);
  // for (let i = 0; i < textContent.length; i++) {
  //   const char = textContent[i];
  //   if (char === 's') {
  //     decorations.push(Decoration.inline(i, i + 1, { nodeName: 'b' }));
  //   }
  // }

  // Mirrors parsemarkdown_basic
  // Handle escapes

  // Handle colors
  // for (const match of textContent.matchAll(/(?<=-=)([0-9a-fA-F]{6})/g)) {
  //   const end = textContent.substring(match.index).indexOf('=-');
  //   if (end === -1) {
  //     break;
  //   }
  //   const hex = match[0];

  //   decorations.push(
  //     Decoration.inline(match.index - 2, match.index + end + 2, {
  //       nodeName: 'span',
  //       style: `color: #${hex};`,
  //     }),
  //   );
  // }

  return DecorationSet.create(doc, decorations);
};

const UPDATE_RATE = 100;
export const markdownDecoratorPlugin = (): Plugin => {
  let i = 1;
  let nextUpdate = Temporal.Now.instant();
  let storedDecorations = DecorationSet.empty;

  return new Plugin({
    props: {
      decorations(state) {
        // Limit update rate to UPDATE_RATEms
        const time = Temporal.Now.instant();
        if (Temporal.Instant.compare(time, nextUpdate) >= 0) {
          storedDecorations = createDecorationSet(state.doc, i);
          i = (i + 1) / (state.doc.textContent.length - 1);
          if (!Number.isFinite(i)) {
            i = 1;
          }
          nextUpdate = time.add({ milliseconds: UPDATE_RATE });
        }

        return storedDecorations;
      },
    },
  });
};

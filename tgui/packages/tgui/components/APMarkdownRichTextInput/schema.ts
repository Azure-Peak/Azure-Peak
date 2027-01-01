import { type Node, Schema } from 'prosemirror-model';

export const schema = new Schema({
  nodes: {
    doc: {
      content: 'plain',
    },
    plain: {
      content: 'text*',
      code: true,
      toDOM: () => ['div', 0],
      parseDOM: [{ tag: 'div', preserveWhitespace: 'full' }],
    },
    text: {},
  },
});

export const createDoc = (value: string): Node =>
  schema.nodes.doc.create(
    null,
    schema.nodes.plain.create(null, value ? schema.text(value) : null),
  );

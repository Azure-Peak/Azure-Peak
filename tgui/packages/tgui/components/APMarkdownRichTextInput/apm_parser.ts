// This basically brain-parasite's marked to make it do what we want
import {
  Marked,
  type Token,
  type TokenizerAndRendererExtension,
  type Tokens,
} from 'marked';
import { addTokenPositions } from 'marked-token-position';
import { Decoration } from 'prosemirror-view';

interface APMColorToken extends Tokens.Generic {
  type: 'apmcolor';
  raw: string;
  color: string;
  tokens: Token[];
}

const apmcolor: TokenizerAndRendererExtension = {
  name: 'apmcolor',
  level: 'inline',
  start(src) {
    return src.match(/-=/)?.index;
  },
  tokenizer(src, tokens): APMColorToken | undefined {
    const rule = /^-=([0-9a-fA-F]{6})(.*?)=-/s;
    const match = rule.exec(src);
    if (match) {
      const token = {
        type: 'apmcolor' as const,
        raw: match[0],
        color: `#${match[1]}`,
        tokens: this.lexer.inlineTokens(match[2]),
      };
      return token;
    }
  },
  renderer(token) {
    return false;
  },
};

interface APMSmallToken extends Tokens.Generic {
  type: 'apmsmall';
  raw: string;
}

const apmsmall: TokenizerAndRendererExtension = {
  name: 'apmsmall',
  level: 'inline',
  start(src) {
    return src.match(/\(\(/)?.index;
  },
  tokenizer(src, tokens): APMSmallToken | undefined {
    const rule = /^\(\((.*?)\)\)/;
    const match = rule.exec(src);
    if (match) {
      const token = {
        type: 'apmsmall' as const,
        raw: match[0],
        tokens: this.lexer.inlineTokens(match[1]),
      };
      return token;
    }
  },
  renderer(token) {
    return false;
  },
};

interface APMBigToken extends Tokens.Generic {
  type: 'apmbig';
  raw: string;
}

const apmbig: TokenizerAndRendererExtension = {
  name: 'apmbig',
  level: 'inline',
  start(src) {
    return src.match(/\^/)?.index;
  },
  tokenizer(src, tokens): APMBigToken | undefined {
    const rule = /^\^(.*?)\^/;
    const match = rule.exec(src);
    if (match) {
      const token = {
        type: 'apmbig' as const,
        raw: match[0],
        tokens: this.lexer.inlineTokens(match[1]),
      };
      return token;
    }
  },
  renderer(token) {
    return false;
  },
};

const TEXT_START = 1;

export const parseDecorations = (s: string): Decoration[] => {
  const marked = new Marked();
  marked.use({ extensions: [apmcolor, apmsmall, apmbig] });
  let tokens: Token[];
  try {
    tokens = new marked.Lexer(marked.defaults).inlineTokens(s);
    addTokenPositions(tokens);
  } catch (error) {
    console.error('Failed to parse markdown decorations', error);
    return [];
  }

  const decorations: Decoration[] = [];
  const stack = [...tokens];
  while (stack.length) {
    const token: Tokens.Generic = stack.pop()!;
    if (token.tokens) {
      stack.push(...token.tokens);
    }

    if (token.type === 'apmcolor') {
      const apmcolor = token as APMColorToken;
      decorations.push(
        Decoration.inline(
          TEXT_START + apmcolor.position.start.offset,
          TEXT_START + apmcolor.position.end.offset,
          { nodeName: 'span', style: `color: ${apmcolor.color};` },
        ),
      );
    } else if (token.type === 'apmsmall') {
      decorations.push(
        Decoration.inline(
          TEXT_START + token.position.start.offset,
          TEXT_START + token.position.end.offset,
          { nodeName: 'span', style: `font-size: 0.8rem;` },
        ),
      );
    } else if (token.type === 'apmbig') {
      decorations.push(
        Decoration.inline(
          TEXT_START + token.position.start.offset,
          TEXT_START + token.position.end.offset,
          { nodeName: 'span', style: `font-size: 1.2rem;` },
        ),
      );
    } else if (token.type === 'em') {
      decorations.push(
        Decoration.inline(
          TEXT_START + token.position.start.offset,
          TEXT_START + token.position.end.offset,
          { nodeName: 'i' },
        ),
      );
    } else if (token.type === 'strong') {
      decorations.push(
        Decoration.inline(
          TEXT_START + token.position.start.offset,
          TEXT_START + token.position.end.offset,
          { nodeName: 'b' },
        ),
      );
    }
  }

  return decorations;
};

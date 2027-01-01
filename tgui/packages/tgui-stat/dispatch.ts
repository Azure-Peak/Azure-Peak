import { flushSync } from 'react-dom';
import { handlers } from './handlers';
import { recordMessage } from './perf';

export function dispatch(type: string, payload: unknown): void {
  const handler = handlers[type];
  if (!handler) {
    return;
  }
  const startedAt = performance.now();
  flushSync(() => {
    handler(payload);
  });
  recordMessage(type, performance.now() - startedAt);
}

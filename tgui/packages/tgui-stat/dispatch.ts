import { handlers } from './handlers';

export function dispatch(type: string, payload: unknown): void {
  handlers[type]?.(payload);
}

import { Component, type ReactNode } from 'react';
import { logger } from 'tgui/logging';
import { PopupRouteError } from './PrefPopup';

type Props = { children: ReactNode };
type State = { error: Error | null };

export class PopupBoundary extends Component<Props, State> {
  state: State = { error: null };

  static getDerivedStateFromError(error: Error): State {
    return { error };
  }

  componentDidCatch(error: Error) {
    logger.error(error.stack || error.message);
  }

  render() {
    const { error } = this.state;
    return error ? <PopupRouteError e={error} /> : this.props.children;
  }
}

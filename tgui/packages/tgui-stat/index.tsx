import './styles/statbrowser.css';
import './styles/main.css';

import { flushSync } from 'react-dom';
import { createRoot } from 'react-dom/client';
import { App } from './App';
import { announceTab, requestVerbs } from './actions';
import { dispatch } from './dispatch';
import { setupFocus } from './focus';
import { setFontSize, setTabsStyle, setTheme } from './handlers';
import { setupPerf } from './perf';
import { DEFAULT_TAB } from './store';

function setupApp(): void {
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', setupApp);
    return;
  }

  setTheme('dark');
  setupFocus();
  setupPerf();
  window.set_font_size = setFontSize;
  window.set_tabs_style = setTabsStyle;

  const container = document.getElementById('react-root');
  if (!container) {
    throw new Error('tgui-stat: react-root is missing');
  }
  const root = createRoot(container);
  flushSync(() => {
    root.render(<App />);
  });

  announceTab(DEFAULT_TAB);
  Byond.sendMessage('Set-Tab', { tab: DEFAULT_TAB });
  Byond.winset(Byond.windowId, { 'is-visible': true });
  Byond.subscribe(dispatch);
  requestVerbs();
}

setupApp();

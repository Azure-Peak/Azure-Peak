import { Component, type ErrorInfo, type ReactNode } from 'react';
import { setTab } from './actions';
import { tabOrder } from './categories';
import { DEBUG_TAB, DEFAULT_TAB, useStat } from './store';
import { DebugTab } from './tabs/DebugTab';
import { LinkTable } from './tabs/LinkTable';
import { McTab } from './tabs/McTab';
import { StatsTab } from './tabs/StatsTab';
import { StatusTab } from './tabs/StatusTab';
import { TurfTab } from './tabs/TurfTab';
import { VerbsTab } from './tabs/VerbsTab';

type TabButtonProps = { name: string; active: boolean };

function TabButton(props: TabButtonProps) {
  const { name, active } = props;
  return (
    <div
      id={name}
      className={active ? 'button active' : 'button'}
      style={{ order: tabOrder(name) }}
      onClick={(event) => {
        setTab(name);
        event.currentTarget.blur();
      }}
    >
      {name}
    </div>
  );
}

function TabBar() {
  const permanentTabs = useStat('permanentTabs');
  const verbTabs = useStat('verbTabs');
  const currentTab = useStat('currentTab');
  const tabsStyle = useStat('tabsStyle');
  const names = Array.from(new Set([...permanentTabs, ...verbTabs])).sort();
  let className = 'button-container';
  if (tabsStyle === 'default') {
    className += ' menu-wrap';
  } else if (tabsStyle === 'classic') {
    className += ' menu-wrap tabs-classic';
  }
  return (
    <div id="menu" className={className}>
      {names.map((name) => (
        <TabButton key={name} name={name} active={name === currentTab} />
      ))}
    </div>
  );
}

type BoundaryProps = { children: ReactNode };
type BoundaryState = { failed: boolean };

class TabBoundary extends Component<BoundaryProps, BoundaryState> {
  state: BoundaryState = { failed: false };

  static getDerivedStateFromError(): BoundaryState {
    return { failed: true };
  }

  componentDidCatch(error: Error, info: ErrorInfo): void {
    Byond.sendMessage({
      type: 'log',
      ns: 'tgui-stat',
      message: `${error.stack || String(error)}\n${info.componentStack ?? ''}`,
    });
  }

  render(): ReactNode {
    if (this.state.failed) {
      return (
        <div>
          This tab failed to draw.{' '}
          <a href="#" onClick={() => window.location.reload()}>
            Reload the panel
          </a>
        </div>
      );
    }
    return this.props.children;
  }
}

function TicketsTab() {
  const rows = useStat('tickets');
  const token = useStat('hrefToken');
  return (
    <LinkTable
      rows={rows}
      hrefFor={(row) => {
        if (row[2]) {
          return `byond://?_src_=holder;admin_token=${token};ahelp=${row[2]};ahelp_action=ticket;statpanel_item_click=left;action=ticket`;
        }
        if (row[3]) {
          return `byond://?src=${row[3]};statpanel_item_click=left`;
        }
        return null;
      }}
    />
  );
}

function Sdql2Tab() {
  const rows = useStat('sdql2');
  return (
    <LinkTable
      rows={rows}
      hrefFor={(row) =>
        row[2] ? `byond://?src=${row[2]};statpanel_item_click=left` : null
      }
    />
  );
}

function Content() {
  const currentTab = useStat('currentTab');
  const verbTabs = useStat('verbTabs');
  const turfName = useStat('turfName');
  let className = 'statcontent';
  let body: ReactNode = null;
  if (currentTab === DEFAULT_TAB) {
    body = <StatusTab />;
  } else if (currentTab === 'Stats') {
    body = <StatsTab />;
  } else if (currentTab === 'MC') {
    className = 'mcstatcontent';
    body = <McTab />;
  } else if (verbTabs.includes(currentTab)) {
    body = <VerbsTab tab={currentTab} />;
  } else if (currentTab === DEBUG_TAB) {
    body = <DebugTab />;
  } else if (currentTab === 'Tickets') {
    body = <TicketsTab />;
  } else if (currentTab === 'SDQL2') {
    body = <Sdql2Tab />;
  } else if (turfName && currentTab === turfName) {
    body = <TurfTab />;
  }
  return (
    <div id="statcontent" className={className}>
      <TabBoundary key={currentTab}>{body}</TabBoundary>
    </div>
  );
}

export function App() {
  return (
    <div className="stat-container">
      <TabBar />
      <div id="under-menu" />
      <Content />
      <div id="under-content" />
    </div>
  );
}

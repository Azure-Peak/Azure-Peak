export type Cell = string | null | undefined;
export type StatusPart = string | Cell[];
export type VerbEntry = [category: string, name: string];
export type TurfEntry = [name: string, ref: string | null, icon: string | null];
export type TabsStyle = 'default' | 'classic' | 'scrollable' | null;

declare global {
  interface Window {
    set_font_size: (size: string) => void;
    set_tabs_style: (style: string) => void;
  }
}

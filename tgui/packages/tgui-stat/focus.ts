export function runAfterFocus(callback: () => void): void {
  setTimeout(callback, 0);
}

export function restoreFocus(): void {
  const active = document.activeElement;
  if (active && (active.tagName === 'INPUT' || active.tagName === 'TEXTAREA')) {
    return;
  }
  runAfterFocus(() => {
    Byond.winset('map', { focus: true });
  });
}

export function runVerb(command: string): void {
  runAfterFocus(() => {
    Byond.command(command);
  });
}

export function setupFocus(): void {
  document.addEventListener('mouseup', restoreFocus);
  document.addEventListener('keyup', restoreFocus);
  document.addEventListener(
    'wheel',
    (event) => {
      if (event.ctrlKey) {
        event.preventDefault();
      }
    },
    { passive: false },
  );
}

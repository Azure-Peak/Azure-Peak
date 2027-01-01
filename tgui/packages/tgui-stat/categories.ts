const TAB_ORDER = new Map<string, number>([
  ['Round Info', 1],
  ['Stats', 2],
  ['MC', 3],
]);

export function tabOfCategory(category: string): string {
  return category.split('.')[0];
}

export function subCategoryOf(category: string): string | null {
  const parts = category.split('.');
  return parts.length > 1 ? parts[1] : null;
}

export function tabOrder(name: string): number {
  return TAB_ORDER.get(name) ?? name.charCodeAt(0);
}

export function compareNames(a: string, b: string): number {
  const upperA = a.toUpperCase();
  const upperB = b.toUpperCase();
  if (upperA < upperB) {
    return -1;
  }
  if (upperA > upperB) {
    return 1;
  }
  return 0;
}

export function sameList<T>(a: readonly T[], b: readonly T[]): boolean {
  if (a === b) {
    return true;
  }
  if (a.length !== b.length) {
    return false;
  }
  for (let i = 0; i < a.length; i++) {
    if (a[i] !== b[i]) {
      return false;
    }
  }
  return true;
}

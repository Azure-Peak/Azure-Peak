type Sample = { count: number; total: number; worst: number };

const byType = new Map<string, Sample>();
const startedAt = performance.now();
let longTasks = 0;

export function recordMessage(type: string, ms: number): void {
  let sample = byType.get(type);
  if (!sample) {
    sample = { count: 0, total: 0, worst: 0 };
    byType.set(type, sample);
  }
  sample.count++;
  sample.total += ms;
  if (ms > sample.worst) {
    sample.worst = ms;
  }
}

export function setupPerf(): void {
  if (typeof PerformanceObserver === 'undefined') {
    return;
  }
  try {
    const observer = new PerformanceObserver((list) => {
      longTasks += list.getEntries().length;
    });
    observer.observe({ type: 'longtask', buffered: true });
  } catch {
    longTasks = -1;
  }
}

export function perfReport(): string {
  let count = 0;
  let total = 0;
  let worst = 0;
  let worstType = 'none';
  const rows: string[] = [];
  const types = Array.from(byType.keys()).sort();
  for (const type of types) {
    const sample = byType.get(type);
    if (!sample) {
      continue;
    }
    count += sample.count;
    total += sample.total;
    if (sample.worst > worst) {
      worst = sample.worst;
      worstType = type;
    }
    const average = sample.total / sample.count;
    rows.push(
      `${type}: ${sample.count} handled, average ${average.toFixed(2)} ms, worst ${sample.worst.toFixed(2)} ms`,
    );
  }
  const uptime = Math.round((performance.now() - startedAt) / 1000);
  return [
    'tgui-stat',
    `Uptime: ${uptime} s`,
    `Messages: ${count}`,
    `Handling total: ${total.toFixed(1)} ms`,
    `Worst: ${worst.toFixed(2)} ms (${worstType})`,
    `Long tasks: ${longTasks < 0 ? 'not available' : longTasks}`,
    '',
    ...rows,
  ].join('\n');
}

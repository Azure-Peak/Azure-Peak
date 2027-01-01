import { useEffect, useState } from 'react';
import { requestVerbs } from '../actions';
import { perfReport } from '../perf';
import { setStat, useStat } from '../store';

const REFRESH_DELAY = 1000;

export function DebugTab() {
  const verbTabs = useStat('verbTabs');
  const permanentTabs = useStat('permanentTabs');
  const verbs = useStat('verbs');
  const [, setTick] = useState(0);

  useEffect(() => {
    const timer = setInterval(() => {
      setTick((tick) => tick + 1);
    }, REFRESH_DELAY);
    return () => clearInterval(timer);
  }, []);

  return (
    <>
      <textarea
        className="debug-report"
        readOnly
        value={perfReport()}
        onFocus={(event) => event.currentTarget.select()}
      />
      <div>
        <a
          href="#"
          onClick={(event) => {
            event.preventDefault();
            setStat('verbs', []);
            setStat('verbTabs', []);
            requestVerbs();
          }}
        >
          Wipe and Update All Verbs
        </a>
      </div>
      <div>Verb Tabs:</div>
      <table>
        <tbody>
          {verbTabs.map((tab) => (
            <tr key={tab}>
              <td>{tab}</td>
            </tr>
          ))}
        </tbody>
      </table>
      <div>Verbs:</div>
      <table>
        <tbody>
          {verbs.map((verb) => (
            <tr key={verb[1]}>
              <td>{verb[0]}</td>
              <td>{verb[1]}</td>
            </tr>
          ))}
        </tbody>
      </table>
      <div>Permanent Tabs:</div>
      <table>
        <tbody>
          {permanentTabs.map((tab) => (
            <tr key={tab}>
              <td>{tab}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </>
  );
}

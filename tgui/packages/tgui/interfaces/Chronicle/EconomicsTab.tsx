import { useState } from 'react';

import { INK_SOFT } from '../common/parchment';
import { BucketsSection } from '../EconomicChronicle/BucketsSection';
import { ContractsSection } from '../EconomicChronicle/ContractsSection';
import { CrownExpensesSection } from '../EconomicChronicle/CrownExpensesSection';
import { EconomySection } from '../EconomicChronicle/EconomySection';
import { MaterialsSection } from '../EconomicChronicle/MaterialsSection';
import { MerchantSection } from '../EconomicChronicle/MerchantSection';
import { ShipsSection } from '../EconomicChronicle/ShipsSection';
import { TreasurySection } from '../EconomicChronicle/TreasurySection';
import type {
  EconomicChronicleData,
  EconomicsPage,
} from '../EconomicChronicle/types';
import { VenturesSection } from '../EconomicChronicle/VenturesSection';
import { subTabStyle, TabHeading } from './shared';

const GOLD = '#f0c759';

const PAGES: { key: EconomicsPage; name: string }[] = [
  { key: 'realm', name: 'The Crown' },
  { key: 'trade', name: 'Trade' },
  { key: 'materials', name: 'Materials' },
  { key: 'contracts', name: 'Contracts' },
  { key: 'ventures', name: 'Smuggling & Dungeons' },
];

export const EconomicsTab = (props: { economics: EconomicChronicleData }) => {
  const { economics } = props;
  const [page, setPage] = useState<EconomicsPage>('realm');
  return (
    <>
      <TabHeading color={GOLD}>Realm Economics</TabHeading>
      <div
        style={{
          color: INK_SOFT,
          fontStyle: 'italic',
          marginBottom: '10px',
          textAlign: 'center',
        }}
      >
        A chronicle of mammons, ships, and crowns.
      </div>
      <div
        style={{
          display: 'flex',
          gap: '8px',
          justifyContent: 'center',
          marginBottom: '12px',
        }}
      >
        {PAGES.map((entry) => (
          <div
            key={entry.key}
            style={subTabStyle(GOLD, entry.key === page)}
            onClick={() => setPage(entry.key)}
          >
            {entry.name}
          </div>
        ))}
      </div>
      <div style={{ lineHeight: 1.35 }}>
        {page === 'realm' && (
          <>
            <TreasurySection
              t={economics.treasury}
              balance={economics.treasury_balance}
            />
            <EconomySection e={economics.economy} />
            <CrownExpensesSection c={economics.crown_expenses} />
          </>
        )}
        {page === 'trade' && (
          <>
            <MerchantSection e={economics.economy} />
            <ShipsSection s={economics.ships} />
            <BucketsSection b={economics.buckets} />
          </>
        )}
        {page === 'materials' && <MaterialsSection m={economics.materials} />}
        {page === 'ventures' && <VenturesSection v={economics.ventures} />}
        {page === 'contracts' && (
          <ContractsSection
            c={economics.contracts}
            rf={economics.royal_favors}
          />
        )}
      </div>
    </>
  );
};

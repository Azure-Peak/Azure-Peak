import { INK_SOFT, SEAL_RED } from '../common/parchment';
import { SummarySegment } from '../common/SummarySegment';
import {
  columnSubheadStyle,
  compactCardStyle,
  compactDataCell,
  Row,
  twoColTable,
  twoColumnLayout,
} from './styles';
import type { VenturesSnapshot } from './types';

export const VenturesSection = (props: { v: VenturesSnapshot }) => {
  const { v } = props;
  return (
    <>
      <div style={compactCardStyle}>
        <SummarySegment
          title="Smuggling"
          items={[
            { label: 'Orders delivered', value: v.orders_delivered },
            { label: 'Total paid', value: v.paid_to_carriers + v.paid_to_bathhouse },
          ]}
        />
        <div style={twoColumnLayout}>
          <div>
            <div style={columnSubheadStyle}>Orders</div>
            <table style={twoColTable}>
              <tbody>
                <Row label="Taken" value={v.orders_taken} />
                <Row label="Delivered" value={v.orders_delivered} />
                <Row label="Seized" value={v.orders_seized} />
                <Row label="Failed" value={v.orders_failed} />
              </tbody>
            </table>
          </div>
          <div>
            <div style={columnSubheadStyle}>Mammons</div>
            <table style={twoColTable}>
              <tbody>
                <Row label="Paid to Carriers" value={v.paid_to_carriers} />
                <Row label="Bathhouse Share" value={v.paid_to_bathhouse} />
                <Row label="Seizure Bounties" value={v.paid_for_seizures} />
                <Row label="Deposits Lost" value={v.deposits_lost} color={SEAL_RED} />
              </tbody>
            </table>
          </div>
        </div>
      </div>
      <div style={compactCardStyle}>
        <SummarySegment
          title="Vaults & Artifacts"
          items={[
            { label: 'Vault income', value: v.bathhouse_vault_income + v.keep_vault_income },
            { label: 'Artifacts shipped', value: v.artifacts_shipped },
          ]}
        />
        <div style={twoColumnLayout}>
          <div>
            <div style={columnSubheadStyle}>Vaults</div>
            <table style={twoColTable}>
              <tbody>
                <Row label="Bathhouse Vault Income" value={v.bathhouse_vault_income} />
                <Row label="Bathhouse Vault Tithe" value={v.bathhouse_vault_tithe} />
                <Row label="Bathhouse Vault Artifacts" value={v.bathhouse_vault_artifacts} />
                <Row label="Keep Vault Income" value={v.keep_vault_income} />
                <Row label="Keep Vault Artifacts" value={v.keep_vault_artifacts} />
              </tbody>
            </table>
          </div>
          <div>
            <div style={columnSubheadStyle}>Shipped by the Merchant</div>
            <table style={twoColTable}>
              <tbody>
                <Row label="Artifacts" value={v.artifacts_shipped} />
                <Row label="Mammons" value={v.artifact_revenue} />
                <Row label="Favor" value={v.artifact_favor} />
              </tbody>
            </table>
          </div>
        </div>
      </div>
      <div style={compactCardStyle}>
        <SummarySegment
          title="Dungeons"
          items={[
            { label: 'Cleared', value: v.dungeons_cleared },
            { label: 'Valuables', value: v.valuables_value },
          ]}
        />
        <div style={twoColumnLayout}>
          <div>
            <div style={columnSubheadStyle}>Totals</div>
            <table style={twoColTable}>
              <tbody>
                <Row label="Dungeons Cleared" value={v.dungeons_cleared} />
                <Row label="Greater Challenges Taken" value={v.challenges_taken} />
                <Row label="Greater Challenges Won" value={v.challenges_won} />
                <Row label="Value of Valuables" value={v.valuables_value} />
                <Row label="Threat Bands Cleared" value={v.threat_bands} />
                <Row label="Blockades Fired" value={v.blockades_fired} />
                <Row label="Blockades Cleared" value={v.blockades_cleared} />
              </tbody>
            </table>
          </div>
          <div>
            <div style={columnSubheadStyle}>Clears</div>
            <table style={twoColTable}>
              <tbody>
                {v.dungeons.map((dungeon) => (
                  <tr key={dungeon.name}>
                    <td style={compactDataCell}>{dungeon.name}</td>
                    <td style={{ ...compactDataCell, color: INK_SOFT }}>
                      {dungeon.region || '-'}
                    </td>
                    <td style={{ ...compactDataCell, textAlign: 'right' }}>
                      {dungeon.clears}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </>
  );
};

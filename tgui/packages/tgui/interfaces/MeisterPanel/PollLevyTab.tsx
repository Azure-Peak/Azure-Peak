import { fieldLabelStyle, fieldValueStyle } from '../common/parchment';
import type { TabProps } from './types';
import { formatMammon } from '../common/format';

export const PollLevyTab = ({ data }: TabProps) => {
  const tax = data.poll_levy;
  const taxUser = data.poll_levy_user;

  return (
    <div className="Parchment__Sheet Parchment__Card">
      <div className="Parchment__Header">Poll Levy</div>
      <div className="Parchment__Field">
        <div style={fieldLabelStyle}>Class</div>
        <div style={fieldValueStyle}>
          {taxUser.category_label || 'No taxable class'}
        </div>
      </div>
      <div className="Parchment__Field">
        <div style={fieldLabelStyle}>Status</div>
        <div style={fieldValueStyle}>
          {tax.exempt ? 'Exempt by Charter' : 'Pays levies'}
        </div>
      </div>
      <div className="Parchment__Field">
        <div style={fieldLabelStyle}>Arrears</div>
        <div style={fieldValueStyle}>
          {tax.owed > 0 ? `${formatMammon(tax.owed)}m owed` : 'None'}
        </div>
      </div>
    </div>
  );
};

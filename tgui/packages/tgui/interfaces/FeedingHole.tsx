import { Window } from '../layouts';
import { ParchmentPage } from './common/parchment';

export const FeedingHole = () => (
  <Window title="Feeding Hole" width={320} height={300} theme="parchment">
    <Window.Content>
      <ParchmentPage
        style={{ boxSizing: 'border-box', height: '100%', padding: '12px' }}
      >
        <div
          className="Parchment__Sheet"
          style={{ padding: '10px 12px', textAlign: 'center' }}
        >
          Feed the hole
        </div>
        <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--ploughmen" />
      </ParchmentPage>
    </Window.Content>
  </Window>
);

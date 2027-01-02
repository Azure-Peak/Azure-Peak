import { useState } from 'react';
import { Stack } from 'tgui-core/components';

import { useBackend } from '../../backend';
import { tabStyle } from '../common/parchment';
import { QuestActiveList } from './QuestActiveList';
import { QuestDraft } from './QuestDraft';
import type { GameMasterData } from './types';

export function QuestColumn() {
  const { data } = useBackend<GameMasterData>();
  const [showActive, setShowActive] = useState(false);

  const activeCount = data.gm_quests?.length ?? 0;

  return (
    <Stack fill vertical>
      <Stack.Item>
        <Stack>
          <Stack.Item grow basis={0}>
            <button
              type="button"
              style={{ ...tabStyle(!showActive), width: '100%' }}
              onClick={() => {
                setShowActive(false);
              }}
            >
              Draft
            </button>
          </Stack.Item>
          <Stack.Item grow basis={0}>
            <button
              type="button"
              style={{ ...tabStyle(showActive), width: '100%' }}
              onClick={() => {
                setShowActive(true);
              }}
            >
              Active ({activeCount})
            </button>
          </Stack.Item>
        </Stack>
      </Stack.Item>
      <Stack.Item grow>
        {showActive ? <QuestActiveList /> : <QuestDraft />}
      </Stack.Item>
    </Stack>
  );
}

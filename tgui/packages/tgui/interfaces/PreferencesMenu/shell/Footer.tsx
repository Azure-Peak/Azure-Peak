import type { AllPagesData } from 'pm/data';
import { usePopupId } from 'pm/popups';
import { useBackendStrict } from 'tgui/backend';
import { Box } from 'tgui-core/components';
import { NavButton } from './NavButton';

export const Footer = () => {
  const { act, data } = useBackendStrict<AllPagesData>();
  const { agevet, hide_pq, parchment_skin, pq, triumphs } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Box className="PreferencesMenu__Footer">
      {hide_pq ? null : (
        <NavButton
          variant="link"
          width="8em"
          onClick={() => act('playerquality')}
        >
          {/* biome-ignore lint/security/noDangerouslySetInnerHtml: text from code */}
          PQ <span dangerouslySetInnerHTML={{ __html: pq }} />
        </NavButton>
      )}
      <NavButton
        variant="link"
        width="7.8em"
        onClick={() => act('triumphs')}
      >
        Triumphs <b>{triumphs}</b>
      </NavButton>
      <NavButton variant="link" onClick={() => act('agevet')}>
        Verified{' '}
        <Box
          inline
          color={agevet ? 'var(--pm-verified)' : 'var(--pm-unverified)'}
        >
          {agevet ? 'YAE!' : 'NAE?'}
        </Box>
      </NavButton>
      <Box className="PreferencesMenu__Spacer" />
      <NavButton
        variant="link"
        width="5.9em"
        onClick={() => setPopupId('LorePrimer')}
      >
        Lore Primer
      </NavButton>
      <NavButton
        variant="link"
        width="5.3em"
        onClick={() => act('changelog')}
      >
        Changelog
      </NavButton>
      <NavButton
        variant="link"
        width="6.3em"
        onClick={() => setPopupId('VerboseLogs')}
      >
        Creator Logs
      </NavButton>
      <NavButton
        variant="link"
        width="6em"
        onClick={() => act('export_save')}
      >
        Export Save
      </NavButton>
      <NavButton
        variant="link"
        width="9em"
        onClick={() => act('parchment_skin')}
      >
        Skin <b>{parchment_skin}</b>
      </NavButton>
    </Box>
  );
};

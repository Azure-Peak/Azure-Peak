import { IndictmentList } from './HumanoidWrit';
import { caputLupinum, writParagraph } from './shared';

export const PurgeWrit = (props: {
  realm: string;
  named?: string | null;
  groupWord?: string | null;
  namePlural?: string | null;
  patron?: string | null;
  crimes: string[];
}) => {
  const { realm, named, groupWord, namePlural, patron, crimes } = props;
  return (
    <>
      <p style={writParagraph}>
        <i>
          Order sent by the Holy Otavan Inquisition, by Writ of the High
          Council:
        </i>
      </p>
      <p style={writParagraph}>
        A {groupWord || 'cult'} of {namePlural || 'heretics'} infests the land
        of {realm}. They are followers of {patron || 'the Archenemy'} and answer
        to no law. No summons is owed them, and by the authority granted us by
        the Accords, it is your right and duty to purge the land of their
        heretical influences.
      </p>
      <IndictmentList crimes={crimes} />
      <p style={writParagraph}>
        By writ of the Holy Otavan Inquisition, in the name of the almighty
        Allfather, let <b>{named || 'the heretic'}</b> and all who collaborates
        with their infernal designs be{' '}
        <span style={caputLupinum}>PURGED</span> from the realm of {realm}. Let
        no one harbour them.
      </p>
      <p style={writParagraph}>
        Take their lyves, slay them as outlaws, uproot their heresy. Let your
        righteous fury and purity purge this land of their influences. Take
        their blood, and send it back to Otava for recordkeeping purposes. This
        order shall mark itself when they are slain.
      </p>
      <p style={writParagraph}>
        <i>Ayat, Allfather&apos;s blessing be upon you.</i>
      </p>
    </>
  );
};

import { type CSSProperties, useState } from 'react';
import { classes } from 'tgui-core/react';

import {
  choiceButtonStyle,
  FONT_BODY,
  FONT_TITLE,
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  inkInputStyle,
  SEAL_AMBER,
  SEAL_RED,
  SERIF,
  titleStyle,
  SEAL_GREEN,
} from '../common/parchment';
import {
  POSTING_TIER_LISTING,
  POSTING_TIER_NOTICE,
  type Posting,
  type PostingTier,
  type TabProps,
} from './types';

const NAME_MAX = 50;
const ROLE_MAX = 50;
const TITLE_MAX = 50;
const BODY_MAX = 500;

const postingGridStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: '1fr 1fr',
  gap: '18px 16px',
  alignItems: 'start',
};

export const PostingsTab = ({ data, act }: TabProps) => {
  const [showForm, setShowForm] = useState(false);

  const listings = data.postings.filter((p) => p.tier === POSTING_TIER_LISTING);
  const notices = data.postings.filter((p) => p.tier === POSTING_TIER_NOTICE);

  return (
    <>
      <div style={{ textAlign: 'right', marginBottom: 8 }}>
        {!showForm ? (
          <button
            type="button"
            style={inkButtonStyle({})}
            onClick={() => setShowForm(true)}
          >
            Make a Posting
          </button>
        ) : (
          <button
            type="button"
            style={inkButtonStyle({})}
            onClick={() => setShowForm(false)}
          >
            Hide Form
          </button>
        )}
      </div>

      {showForm && (
        <PostingForm data={data} act={act} onClose={() => setShowForm(false)} />
      )}

      <PostingGroup
        title="Standing Listings"
        empty="No standing listings have been pinned."
        postings={listings}
        act={act}
      />

      <PostingGroup
        title="Notices"
        empty="No notices on the board."
        postings={notices}
        act={act}
      />
    </>
  );
};

const PostingGroup = ({
  title,
  empty,
  postings,
  act,
}: {
  title: string;
  empty: string;
  postings: Posting[];
  act: TabProps['act'];
}) =>
  postings.length === 0 ? (
    <div className="Parchment__Sheet" style={{ margin: '14px 0 0' }}>
      <div className="Parchment__Header">{title}</div>
      <div style={{ color: INK_FAINT, textAlign: 'center', padding: '12px 0' }}>
        {empty}
      </div>
    </div>
  ) : (
    <>
      <div className="Parchment__Header Parchment__Header--bar">{title}</div>
      <div style={postingGridStyle}>
        {postings.map((p) => (
          <PostingCard key={p.posting_id} posting={p} act={act} />
        ))}
      </div>
    </>
  );

const PostingCard = ({
  posting,
  act,
}: {
  posting: Posting;
  act: TabProps['act'];
}) => {
  const isListing = posting.tier === POSTING_TIER_LISTING;
  return (
    <div
      className="Parchment__Paper Parchment__Pinned"
      style={{ '--tilt': 0.5, padding: '14px 16px 10px' } as CSSProperties}
    >
      <div
        className={classes([
          'Parchment__Pin',
          isListing && 'Parchment__Pin--gold',
        ])}
      />
      <div style={{ display: 'flex', alignItems: 'baseline' }}>
        <div
          style={{
            flex: 1,
            fontSize: FONT_TITLE,
            fontWeight: 'bold',
            color: INK,
            fontFamily: SERIF,
          }}
        >
          {posting.title}
        </div>
        <div
          style={{
            color: INK_FAINT,
            fontSize: FONT_BODY,
          }}
        >
          {posting.posted_at_label}
          {posting.expires_in_label && ` · expires ${posting.expires_in_label}`}
        </div>
      </div>

      {isListing && (
        <div
          style={{
            color: SEAL_AMBER,
            fontSize: FONT_BODY,
            marginTop: '2px',
          }}
        >
          Standing Listing
        </div>
      )}

      <div
        style={{
          marginTop: '6px',
          marginBottom: '6px',
          whiteSpace: 'pre-wrap',
          color: INK,
        }}
      >
        {posting.body}
      </div>

      <div
        style={{
          display: 'flex',
          alignItems: 'center',
          marginTop: '6px',
        }}
      >
        <div
          style={{
            flex: 1,
            color: INK_SOFT,
            fontStyle: 'italic',
            fontSize: FONT_BODY,
          }}
        >
          - {posting.poster_name}
          {posting.poster_title && `, ${posting.poster_title}`}
          {!posting.signature_attested && (
            <span
              style={{
                color: INK_FAINT,
                fontSize: FONT_BODY,
                marginLeft: '6px',
              }}
            >
              (unattested, yet)
            </span>
          )}
        </div>
        {!!posting.is_own && (
          <button
            type="button"
            style={inkButtonStyle({ color: SEAL_RED })}
            onClick={() =>
              act('remove_post', { posting_id: posting.posting_id })
            }
          >
            Take Down
          </button>
        )}
        {!posting.is_own && !!posting.can_authority_remove && (
          <button
            type="button"
            style={inkButtonStyle({ color: SEAL_RED })}
            onClick={() =>
              act('authority_remove_post', { posting_id: posting.posting_id })
            }
          >
            Remove (Authority)
          </button>
        )}
      </div>
    </div>
  );
};

const PostingForm = ({
  data,
  act,
  onClose,
}: TabProps & { onClose: () => void }) => {
  const [tier, setTier] = useState<PostingTier>(POSTING_TIER_NOTICE);
  const [title, setTitle] = useState('');
  const [body, setBody] = useState('');
  const [posterName, setPosterName] = useState(data.user_default_name || '');
  const [posterTitle, setPosterTitle] = useState(data.user_default_role || '');

  const titleValid = title.length > 0 && title.length <= TITLE_MAX;
  const bodyValid = body.length > 0 && body.length <= BODY_MAX;
  const nameValid = posterName.length > 0 && posterName.length <= NAME_MAX;
  const roleValid = posterTitle.length <= ROLE_MAX;
  const valid = titleValid && bodyValid && nameValid && roleValid;

  const willReplaceNotice =
    tier === POSTING_TIER_NOTICE && !!data.has_active_notice;
  const willReplaceListing =
    tier === POSTING_TIER_LISTING && !!data.has_active_listing;

  const onPost = () => {
    if (!valid) {
      return;
    }
    if (willReplaceListing) {
      const ok = confirm(
        'You already have a Standing Listing posted. Posting a new one will replace it. Proceed?',
      );
      if (!ok) {
        return;
      }
    }
    act('make_post', {
      tier,
      title,
      body,
      poster_name: posterName,
      poster_title: posterTitle,
    });
    onClose();
  };

  return (
    <div className="Parchment__Paper">
      <div style={{ ...titleStyle, marginBottom: '8px' }}>Pin a Posting</div>

      {!!data.can_post_listing && (
        <div style={{ marginBottom: 10 }}>
          <div style={fieldLabel}>Kind of posting</div>
          <div style={{ display: 'flex', gap: 4, marginTop: 4 }}>
            <button
              type="button"
              style={choiceButtonStyle(tier === POSTING_TIER_NOTICE)}
              onClick={() => setTier(POSTING_TIER_NOTICE)}
            >
              Notice (expires in 30m)
            </button>
            <button
              type="button"
              style={choiceButtonStyle(tier === POSTING_TIER_LISTING)}
              onClick={() => setTier(POSTING_TIER_LISTING)}
            >
              Standing Listing (no expiry)
            </button>
          </div>
        </div>
      )}

      <FormField
        label="Title"
        value={title}
        onChange={setTitle}
        max={TITLE_MAX}
      />
      <FormField
        label="Body"
        value={body}
        onChange={setBody}
        max={BODY_MAX}
        multiline
      />
      <FormField
        label="Signed as"
        value={posterName}
        onChange={setPosterName}
        max={NAME_MAX}
      />
      <FormField
        label="Title or role"
        value={posterTitle}
        onChange={setPosterTitle}
        max={ROLE_MAX}
        optional
      />

      {willReplaceNotice && (
        <div
          style={{
            color: SEAL_AMBER,
            fontSize: FONT_BODY,
            marginTop: 6,
          }}
        >
          You have a Notice already posted. Pinning this will take it down.
        </div>
      )}
      {willReplaceListing && (
        <div
          style={{
            color: SEAL_AMBER,
            fontSize: FONT_BODY,
            marginTop: 6,
          }}
        >
          You have a Standing Listing already posted. Pinning this will take it
          down.
        </div>
      )}

      <div
        style={{
          display: 'flex',
          justifyContent: 'flex-end',
          gap: 6,
          marginTop: 10,
        }}
      >
        <button type="button" style={inkButtonStyle({})} onClick={onClose}>
          Cancel
        </button>
        <button
          type="button"
          style={inkButtonStyle({ color: SEAL_GREEN, disabled: !valid })}
          disabled={!valid}
          onClick={onPost}
        >
          Pin Posting
        </button>
      </div>
    </div>
  );
};

const fieldLabel = {
  color: SEAL_AMBER,
  fontSize: FONT_BODY,
};

const FormField = ({
  label,
  value,
  onChange,
  max,
  multiline,
  optional,
}: {
  label: string;
  value: string;
  onChange: (v: string) => void;
  max: number;
  multiline?: boolean;
  optional?: boolean;
}) => {
  const overLimit = value.length > max;
  return (
    <div style={{ marginBottom: 8 }}>
      <div style={{ display: 'flex', alignItems: 'baseline' }}>
        <div style={{ ...fieldLabel, flex: 1 }}>
          {label}
          {optional && (
            <span style={{ color: INK_FAINT, marginLeft: 4 }}>(optional)</span>
          )}
        </div>
        <div
          style={{
            color: overLimit ? SEAL_RED : INK_FAINT,
            fontSize: FONT_BODY,
          }}
        >
          {value.length} / {max}
        </div>
      </div>
      {multiline ? (
        <textarea
          value={value}
          onChange={(e) => onChange(e.target.value)}
          rows={5}
          style={{
            ...inkInputStyle,
            width: '100%',
            boxSizing: 'border-box',
            resize: 'vertical',
          }}
        />
      ) : (
        <input
          type="text"
          value={value}
          onChange={(e) => onChange(e.target.value)}
          style={{
            ...inkInputStyle,
            width: '100%',
            boxSizing: 'border-box',
          }}
        />
      )}
    </div>
  );
};

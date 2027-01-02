import { PrefPopupGuard, PrefRow, SearchPicker } from 'pm/components';
import {
  getClassDisplayOrder,
  getClassDisplayTitle,
  useConstantPrefs,
} from 'pm/constant_data';
import {
  type PopupData,
  registerPopup,
  usePopupBackend,
  usePopupContext,
} from 'pm/popups';
import { NavButton } from 'pm/shell/NavButton';
import type { ClassPreference } from 'pm/tabs/CharacterCreator/data';
import { useEffect, useRef, useState } from 'react';
import { Box, Button, TextArea } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

const UNSET = 'Unset';
const COUNTER_THRESHOLD = 1000;
const SEARCH_THRESHOLD = 10;

type FieldBase = {
  key: string;
  label: string;
  note: string | null;
  footnote: string | null;
};

type ChoiceField = FieldBase & {
  type: 'choice';
  options: string[];
  groups?: Record<string, string | null>;
  value: string | null;
};

type TextField = FieldBase & {
  type: 'text';
  value: string | null;
  max_length: number;
  multiline: BooleanLike;
  preview: TrustedHTML | null;
};

type TogglesField = FieldBase & {
  type: 'toggles';
  options: string[];
  picked: string[];
  locked_reason: string | null;
};

type Field = ChoiceField | TextField | TogglesField;

type ClassPrefs = {
  title: string;
  pref: ClassPreference | null;
  is_set: BooleanLike;
  fields: Field[];
};

type PopupClassPreferencesData = {
  class_prefs: ClassPrefs[];
  titles_pref: string;
} & PopupData;

export type PopupClassPreferencesContext = { job: string | null };

const PopupClassPreferences = () => {
  const [constantData] = useConstantPrefs();
  const { data } = usePopupBackend<PopupClassPreferencesData>();
  const { class_prefs, popup_data_ready } = data;

  return (
    <PrefPopupGuard
      title="Class Preferences"
      disableScroll
      loadingScreenText="Loading..."
      width="760px"
      height="80vh"
      dependencies={[constantData, class_prefs, popup_data_ready]}
    >
      <PopupClassPreferencesInner />
    </PrefPopupGuard>
  );
};

declare module 'pm/popups' {
  interface PopupRegistry {
    ClassPreferences: 'class_preferences';
  }
  interface PopupContextRegistry {
    ClassPreferences: PopupClassPreferencesContext;
  }
}
registerPopup('ClassPreferences', 'class_preferences', PopupClassPreferences);

const PopupClassPreferencesInner = () => {
  const [constantData] = useConstantPrefs();
  const [context, setContext] = usePopupContext<PopupClassPreferencesContext>();
  const { act, data } = usePopupBackend<PopupClassPreferencesData>();
  const { class_prefs, titles_pref } = data;

  if (!constantData) {
    return null;
  }

  const sorted = [...class_prefs].sort(
    (a, b) =>
      getClassDisplayOrder(constantData, a.title) -
      getClassDisplayOrder(constantData, b.title),
  );
  const groups = [
    { name: 'Classes you picked', entries: sorted.filter((cls) => cls.pref) },
    { name: 'Other classes', entries: sorted.filter((cls) => !cls.pref) },
  ].filter((group) => group.entries.length);
  const selected =
    sorted.find((cls) => cls.title === context?.job) ?? groups[0]?.entries[0];

  if (!selected) {
    return null;
  }

  return (
    <Box className="PreferencesMenu__ClassPreferences">
      <Box className="PreferencesMenu__ClassPreferences__List">
        {groups.map((group) => (
          <Box key={group.name}>
            <Box className="PreferencesMenu__ClassPreferences__Group">
              {group.name}
            </Box>
            {group.entries.map((cls) => (
              <NavButton
                key={cls.title}
                variant="rail"
                selected={cls === selected}
                onClick={() => setContext({ job: cls.title })}
              >
                <span>
                  {getClassDisplayTitle(constantData, cls.title, titles_pref)}
                </span>
                {cls.is_set ? <span>Set</span> : null}
              </NavButton>
            ))}
          </Box>
        ))}
      </Box>
      <Box
        key={selected.title}
        className="PreferencesMenu__ClassPreferences__Form"
      >
        <Box className="PreferencesMenu__ClassPreferences__Header">
          {getClassDisplayTitle(constantData, selected.title, titles_pref)}
          <Button.Confirm
            confirmContent="Really Reset?"
            disabled={!selected.is_set}
            icon="rotate-left"
            onClick={() => act('reset_subprefs', { job: selected.title })}
          >
            Reset
          </Button.Confirm>
        </Box>
        {selected.fields.map((field) => (
          <ClassPreferenceField
            key={field.key}
            field={field}
            onSet={(value) =>
              act('set_subpref', {
                job: selected.title,
                key: field.key,
                value,
              })
            }
          />
        ))}
      </Box>
    </Box>
  );
};

type FieldProps<T extends Field> = {
  field: T;
  onSet: (value: string | null) => void;
};

const ClassPreferenceField = (props: FieldProps<Field>) => {
  const { field, onSet } = props;
  const { note, footnote } = field;

  return (
    <>
      {note ? (
        <Box className="PreferencesMenu__ClassPreferences__Note">{note}</Box>
      ) : null}
      {field.type === 'choice' ? (
        <ChoiceInput field={field} onSet={onSet} />
      ) : field.type === 'toggles' ? (
        <TogglesInput field={field} onSet={onSet} />
      ) : field.multiline ? (
        <MultilineInput field={field} onSet={onSet} />
      ) : (
        <PrefRow.Field
          label={field.label}
          maxLength={field.max_length}
          placeholder={UNSET}
          value={field.value}
          onCommit={onSet}
        />
      )}
      {footnote ? (
        <Box className="PreferencesMenu__ClassPreferences__Note">
          {footnote}
        </Box>
      ) : null}
    </>
  );
};

const ChoiceInput = (props: FieldProps<ChoiceField>) => {
  const { field, onSet } = props;
  const { groups, label, options, value } = field;

  if (groups || options.length > SEARCH_THRESHOLD) {
    return (
      <PrefRow label={label}>
        <SearchPicker
          groups={groups}
          options={options}
          pinned={UNSET}
          selected={value ?? UNSET}
          onSelected={(option) => onSet(option === UNSET ? null : option)}
        />
      </PrefRow>
    );
  }

  return (
    <PrefRow.Dropdown
      label={label}
      options={[UNSET, ...options]}
      selected={value ?? UNSET}
      onSelected={(option) => onSet(option === UNSET ? null : option)}
    />
  );
};

const TogglesInput = (props: FieldProps<TogglesField>) => {
  const { field, onSet } = props;
  const { label, options, picked, locked_reason } = field;

  return (
    <PrefRow label={label}>
      {options.map((option) => (
        <Button.Checkbox
          key={option}
          checked={picked.includes(option)}
          disabled={!!locked_reason}
          tooltip={locked_reason}
          onClick={() => onSet(option)}
        >
          {option}
        </Button.Checkbox>
      ))}
    </PrefRow>
  );
};

const MultilineInput = (props: FieldProps<TextField>) => {
  const { field, onSet } = props;
  const { label, max_length, preview } = field;
  const saved = field.value ?? '';
  const [draft, setDraft] = useState(saved);
  const latest = useRef({ draft, saved, onSet });
  latest.current = { draft, saved, onSet };

  const commit = () => {
    const { draft, saved, onSet } = latest.current;
    if (draft.trim() !== saved.trim()) {
      onSet(draft);
    }
  };

  useEffect(() => {
    setDraft(saved);
  }, [saved]);

  useEffect(() => commit, []);

  return (
    <Box className="PreferencesMenu__ClassPreferences__Text">
      <Box className="PreferencesMenu__ClassPreferences__Text__Label">
        <span>{label}</span>
        {max_length <= COUNTER_THRESHOLD ? (
          <span>
            {draft.length} / {max_length}
          </span>
        ) : null}
      </Box>
      <TextArea
        fluid
        maxLength={max_length}
        value={draft}
        onBlur={commit}
        onChange={setDraft}
      />
      {preview ? (
        <Box
          preserveWhitespace
          className="PreferencesMenu__ClassPreferences__Preview"
        >
          <div
            // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
            dangerouslySetInnerHTML={{ __html: preview }}
          />
        </Box>
      ) : null}
    </Box>
  );
};

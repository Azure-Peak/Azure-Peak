import { usePopupId } from 'pm/popups';
import { useEffect, useRef } from 'react';
import { useClickSounds } from 'tgui/interfaces/common/menuSounds';

export const useMenuSounds = () => {
  const { play, voice } = useClickSounds();
  const [popupId] = usePopupId();

  const lastPopup = useRef(popupId);
  useEffect(() => {
    if (lastPopup.current === popupId) return;
    lastPopup.current = popupId;
    play(popupId ? 'open' : 'close');
  }, [popupId]);

  const lastVoice = useRef(voice);
  useEffect(() => {
    if (lastVoice.current === voice) return;
    lastVoice.current = voice;
    play('press');
  }, [voice]);
};

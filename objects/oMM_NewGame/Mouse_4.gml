global.current_night = 1;
audio_stop_sound(snd_menu_music);
action_create_object(oFadeToNextRoom, 0, 0);
action_change_object(oMM_NewGame_Not, 1);

/// @description Trigger easter egg jumpscare after music box finishes

if (!bear_music_box_active) {
    exit;
}

if (bear_sound_handle == -1 || !audio_is_playing(bear_sound_handle)) {
    bear_music_box_active = false;
    bear_sound_handle = -1;

    if (global.game_state == GAME_STATE.PLAYING) {
        trigger_jumpscare(ANIMATRONIC.ARCHIE);
    }
}

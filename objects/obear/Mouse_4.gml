/// @description Bear easter egg sounds (5% music box)

if (global.game_state != GAME_STATE.PLAYING) {
    exit;
}

var bear_volume = 0.25;

// Music box is unskippable once it starts.
if (bear_music_box_active && bear_sound_handle != -1 && audio_is_playing(bear_sound_handle)) {
    exit;
}

if (bear_sound_handle != -1 && audio_is_playing(bear_sound_handle)) {
    audio_stop_sound(bear_sound_handle);
}
bear_sound_handle = -1;

var roll = irandom(99);
if (roll < 5) {
    if (audio_exists(snd_bear_music_box)) {
        bear_sound_handle = audio_play_sound(snd_bear_music_box, 5, false);
        if (bear_sound_handle != -1) {
            audio_sound_gain(bear_sound_handle, bear_volume, 0);
        }
        bear_music_box_active = true;
    }
    exit;
}

var snd = choose(snd_bear_echo3b, snd_bear_freddy_beatbox, snd_bear_gregory_vent);
if (audio_exists(snd)) {
    bear_sound_handle = audio_play_sound(snd, 5, false);
    if (bear_sound_handle != -1) {
        audio_sound_gain(bear_sound_handle, bear_volume, 0);
    }
}
bear_music_box_active = false;

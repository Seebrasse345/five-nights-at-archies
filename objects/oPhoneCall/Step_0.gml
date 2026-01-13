/// @description Handle phone call playback

// Wait for delay before starting phone call
if (!phone_started && !global.phone_call_done) {
    phone_delay--;

    if (phone_delay <= 0) {
        // Start the phone call
        if (audio_exists(snd_phonecall)) {
            phone_sound = audio_play_sound(snd_phonecall, 1, false);
            phone_playing = true;
            phone_started = true;
            global.phone_call_done = true;
        }
    }
}

// Check if phone call finished
if (phone_playing && phone_sound != -1) {
    if (!audio_is_playing(phone_sound)) {
        phone_playing = false;
    }
}

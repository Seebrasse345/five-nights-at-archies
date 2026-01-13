/// @description Handle phone call playback

// State machine for phone system
switch (phone_state) {
    case 0: // Waiting for ringtone to start
        if (!global.phone_call_done) {
            ringtone_delay--;
            if (ringtone_delay <= 0) {
                // Start the ringtone (looping)
                if (audio_exists(snd_ringtone)) {
                    ringtone_sound = audio_play_sound(snd_ringtone, 2, true);
                    ringtone_playing = true;
                    ringtone_started = true;
                    phone_state = 1;
                }
            }
        } else {
            // Phone call already done, skip to state 3
            phone_state = 3;
        }
        break;

    case 1: // Ringtone playing, waiting for user to click phone
        // Nothing to do here - handled by oPhone click
        break;

    case 2: // Phone call playing
        // Check if phone call finished
        if (phone_playing && phone_sound != -1) {
            if (!audio_is_playing(phone_sound)) {
                phone_playing = false;
                phone_state = 3;
            }
        }
        break;

    case 3: // Done - nothing playing
        // Idle state
        break;
}

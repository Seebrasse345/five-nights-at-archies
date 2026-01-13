/// @description Click to interact with phone

with (oPhoneCall) {
    switch (phone_state) {
        case 1: // Ringtone playing - start phone call
            // Stop ringtone
            if (ringtone_playing && ringtone_sound != -1) {
                audio_stop_sound(ringtone_sound);
                ringtone_playing = false;
            }
            // Start phone call
            if (audio_exists(snd_phonecall)) {
                phone_sound = audio_play_sound(snd_phonecall, 1, false);
                phone_playing = true;
                phone_started = true;
                global.phone_call_done = true;
                phone_state = 2;
            }
            break;

        case 2: // Phone call playing - stop it
            if (phone_playing && phone_sound != -1) {
                audio_stop_sound(phone_sound);
                phone_playing = false;
                phone_state = 3;
            }
            break;

        default:
            // State 0 or 3 - nothing to do
            break;
    }
}

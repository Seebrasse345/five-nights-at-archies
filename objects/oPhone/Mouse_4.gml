/// @description Click to skip phone call

// Stop the phone call audio
with (oPhoneCall) {
    if (phone_playing && phone_sound != -1) {
        audio_stop_sound(phone_sound);
        phone_playing = false;
    }
}

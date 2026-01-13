/// @description Phone Call - Night 1

// Phone call state
phone_playing = false;
phone_sound = -1;
phone_started = false;

// Ringtone state
ringtone_playing = false;
ringtone_sound = -1;
ringtone_delay = 240 + irandom(60); // 4-5 second delay before ringtone starts (240-300 frames)
ringtone_started = false;

// Global variable to track if phone call has been done this night
if (!variable_global_exists("phone_call_done")) {
    global.phone_call_done = false;
}

// Track phone state: 0 = waiting for ringtone, 1 = ringtone playing, 2 = phone call playing, 3 = done
phone_state = 0;

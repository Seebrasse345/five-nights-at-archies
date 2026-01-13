/// @description Phone Call - Night 1

// Phone call state
phone_playing = false;
phone_sound = -1;
phone_delay = 60; // 1 second delay before phone starts (60 frames at 60fps)
phone_started = false;

// Global variable to track if phone call has been done this night
if (!variable_global_exists("phone_call_done")) {
    global.phone_call_done = false;
}

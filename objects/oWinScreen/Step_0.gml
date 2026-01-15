/// @description Handle Win Screen

// Fade in
if (alpha < 1) {
    alpha += fade_speed;
    if (alpha > 1) alpha = 1;
}

// Celebration timer
celebrate_timer++;

// Countdown to allow continue
if (continue_delay > 0) {
    continue_delay--;
} else {
    can_continue = true;
}

// Check for continue input
    if (can_continue) {
        if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter)) {
            debug_log("Continuing after win");
            // Go to newspaper or next night
            if (global.current_night < 7) {
                global.current_night = clamp(global.current_night + 1, 1, 7);
                debug_log("Advancing to Night " + string(global.current_night));
                room_goto(rmNewspaper);
            } else {
                // Beat all nights!
                room_goto(rmMainMenu_Normal);
            }
    }
}

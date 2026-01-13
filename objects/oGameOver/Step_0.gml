/// @description Handle Game Over Input

// Fade in
if (alpha < 1) {
    alpha += fade_speed;
    if (alpha > 1) alpha = 1;
}

// Countdown to allow restart
if (restart_delay > 0) {
    restart_delay--;
} else {
    can_restart = true;
}

// Check for restart input
if (can_restart) {
    if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter)) {
        debug_log("Restarting from Game Over");
        room_goto(rmMainMenu_Normal);
    }
}

/// @description Click to skip warning screen

// Check for click or key press to skip
if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter)) {
    // Skip the countdown and go to next room
    warning = 0;
    alarm[0] = -1; // Cancel alarm
    action_create_object(oFadeToNextRoom, 0, 0);
}

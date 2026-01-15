/// @description Allow skipping the newspaper with a click anywhere

if (mouse_check_button_pressed(mb_left)) {
    alarm[0] = -1;
    if (!instance_exists(oFadeToNextRoom)) {
        action_create_object(oFadeToNextRoom, 0, 0);
    }
}

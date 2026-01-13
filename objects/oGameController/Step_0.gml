/// @description Handle fullscreen toggle and window scaling

// Toggle fullscreen with F4 or F11
if (keyboard_check_pressed(vk_f4) || keyboard_check_pressed(vk_f11)) {
    global.is_fullscreen = !global.is_fullscreen;

    if (global.is_fullscreen) {
        window_set_fullscreen(true);
    } else {
        window_set_fullscreen(false);
        // Reset to default window size
        window_set_size(global.base_width, global.base_height);
        window_center();
    }
}

// ESC to exit fullscreen (optional - keeps ESC for menu later)
if (keyboard_check_pressed(vk_escape) && global.is_fullscreen) {
    global.is_fullscreen = false;
    window_set_fullscreen(false);
    window_set_size(global.base_width, global.base_height);
    window_center();
}

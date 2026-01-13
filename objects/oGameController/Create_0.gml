/// @description Initialize game settings

// Base game resolution
global.base_width = 1280;
global.base_height = 720;

// Set up proper display scaling
display_set_gui_size(global.base_width, global.base_height);

// Track fullscreen state
global.is_fullscreen = false;

// Ensure only one instance exists
if (instance_number(oGameController) > 1) {
    instance_destroy();
}

/// @description Camera Effects Controller Functions

/// @function update_camera_swivel()
/// @description Updates the swivel effect - call every step when camera is up
function update_camera_swivel() {
    if (!global.camera_up) return;

    // Update swivel timer (sine wave motion for smooth panning)
    global.cam_swivel_timer += CAM_SWIVEL_SPEED;

    // Calculate offset using sine wave (smooth back-and-forth)
    global.cam_swivel_offset = sin(global.cam_swivel_timer) * CAM_SWIVEL_MAX_OFFSET;

    // Update zoom using a different phase sine wave (creates subtle lens movement)
    var zoom_wave = (sin(global.cam_swivel_timer * 0.7) + 1) / 2; // 0 to 1 range
    global.cam_zoom_factor = lerp(CAM_ZOOM_MIN, CAM_ZOOM_MAX, zoom_wave);
}

/// @function reset_camera_swivel()
/// @description Resets swivel to center - call when switching cameras or lowering monitor
function reset_camera_swivel() {
    global.cam_swivel_offset = 0;
    global.cam_swivel_timer = 0;
    global.cam_zoom_factor = 1.0;
}

/// @function get_parallax_offset(layer_factor)
/// @description Returns the offset for a given parallax layer
/// @param {real} layer_factor The parallax factor (1.0 = full movement, 0 = none)
function get_parallax_offset(layer_factor) {
    return global.cam_swivel_offset * layer_factor;
}

/// @description Update static overlay position for parallax

if (global.camera_up) {
    // Move static overlay with parallax (moves slower than background, appears closer)
    x = base_x + get_parallax_offset(PARALLAX_STATIC_FACTOR);
}

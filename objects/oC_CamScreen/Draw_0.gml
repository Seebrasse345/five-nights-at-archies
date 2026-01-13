/// @description Draw camera feed with swivel and zoom effects

if (!global.camera_up) {
    // Draw normally when camera is down
    draw_self();
    exit;
}

// Calculate draw parameters with swivel offset
var draw_x = base_x + get_parallax_offset(1.0); // Full parallax for background
var draw_y = base_y;
var draw_scale = global.cam_zoom_factor;

// Get sprite dimensions
var spr_w = sprite_get_width(sprite_index);
var spr_h = sprite_get_height(sprite_index);

// Calculate centered position for zoom (zoom from center, not corner)
var center_x = base_x + spr_w / 2;
var center_y = base_y + spr_h / 2;

// Offset for swivel
var final_x = center_x - (spr_w * draw_scale) / 2 + get_parallax_offset(1.0);
var final_y = center_y - (spr_h * draw_scale) / 2;

// Draw sprite scaled from center with swivel offset
draw_sprite_ext(
    sprite_index,
    image_index,
    final_x,
    final_y,
    draw_scale,
    draw_scale,
    0,
    c_white,
    1
);

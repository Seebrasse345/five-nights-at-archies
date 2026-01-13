/// @description Draw Jumpscare

// Black background
draw_set_color(c_black);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);

// Draw the animatronic sprite scaled and centered
if (sprite_exists(jumpscare_sprite)) {
    var sprite_w = sprite_get_width(jumpscare_sprite);
    var sprite_h = sprite_get_height(jumpscare_sprite);

    // Draw scaled sprite centered on screen
    draw_sprite_ext(
        jumpscare_sprite,
        0,
        scare_x,
        scare_y,
        current_scale,
        current_scale,
        0,
        c_white,
        1
    );
}

// Red vignette effect for extra scariness
var vignette_alpha = 0.3 + (current_scale * 0.1);
draw_set_alpha(vignette_alpha);
draw_set_color(c_red);

// Draw gradient from edges
var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();
draw_rectangle(0, 0, 100, gui_h, false);
draw_rectangle(gui_w - 100, 0, gui_w, gui_h, false);
draw_rectangle(0, 0, gui_w, 80, false);
draw_rectangle(0, gui_h - 80, gui_w, gui_h, false);

draw_set_alpha(1);
draw_set_color(c_white);

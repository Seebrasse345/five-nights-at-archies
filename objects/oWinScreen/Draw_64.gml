/// @description Draw Win Screen - 6 AM!

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

// Black background with fade
draw_set_alpha(alpha);
draw_set_color(c_black);
draw_rectangle(0, 0, gui_w, gui_h, false);

// Set up text
draw_set_font(-1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Big "6 AM" text with pulsing effect
var pulse = 1 + sin(celebrate_timer * 0.05) * 0.1;
draw_set_color(c_white);
draw_text_transformed(gui_w / 2, gui_h / 2 - 40, "6 AM", 5 * pulse, 5 * pulse, 0);

// Congratulations text
draw_set_color(c_lime);
draw_text_transformed(gui_w / 2, gui_h / 2 + 60, "You survived!", 2, 2, 0);

// Night completed info
draw_set_color(c_yellow);
draw_text_transformed(gui_w / 2, gui_h / 2 + 110, "Night " + string(global.current_night) + " Complete", 1.5, 1.5, 0);

// Continue prompt (only show when can continue)
if (can_continue) {
    // Blinking effect
    if ((current_time div 500) mod 2 == 0) {
        draw_set_color(c_gray);
        draw_text(gui_w / 2, gui_h - 80, "Click or press SPACE to continue");
    }
}

// Reset draw settings
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

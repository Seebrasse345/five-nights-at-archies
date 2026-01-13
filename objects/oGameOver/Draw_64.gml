/// @description Draw Game Over Screen

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

// Black background with fade
draw_set_alpha(alpha);
draw_set_color(c_black);
draw_rectangle(0, 0, gui_w, gui_h, false);

// Game Over text
draw_set_font(-1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Main "GAME OVER" text
draw_set_color(c_red);
draw_text_transformed(gui_w / 2, gui_h / 2 - 50, "GAME OVER", 3, 3, 0);

// Subtitle based on what killed the player
draw_set_color(c_white);
var killer_name = "";
switch (global.jumpscare_animatronic) {
    case ANIMATRONIC.ARCHIE:
        killer_name = "Archie got you!";
        break;
    case ANIMATRONIC.SWIFTY:
        killer_name = "Swifty got you!";
        break;
    case ANIMATRONIC.GREENY:
        killer_name = "Greeny got you!";
        break;
    default:
        killer_name = "You didn't survive the night...";
        break;
}
draw_text_transformed(gui_w / 2, gui_h / 2 + 30, killer_name, 1.5, 1.5, 0);

// Restart prompt (only show when can restart)
if (can_restart) {
    // Blinking effect
    if ((current_time div 500) mod 2 == 0) {
        draw_set_color(c_gray);
        draw_text(gui_w / 2, gui_h / 2 + 100, "Click or press SPACE to return to menu");
    }
}

// Night info
draw_set_color(c_dkgray);
draw_text(gui_w / 2, gui_h - 50, "Night " + string(global.current_night));

// Reset draw settings
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

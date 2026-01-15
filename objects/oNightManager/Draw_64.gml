/// @description Draw HUD

// Only draw HUD if not in camera view
if (global.camera_up) {
    exit;
}

// Set drawing properties
draw_set_font(-1); // Default font
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// ============================================
// POWER METER (Bottom left)
// ============================================
var power_x = 32;
var power_y = display_get_gui_height() - 80;

// "Usage" text
draw_set_color(c_white);
draw_text(power_x, power_y, "Usage");

// Power bar background
var bar_width = 100;
var bar_height = 16;
draw_set_color(c_dkgray);
draw_rectangle(power_x, power_y + 24, power_x + bar_width, power_y + 24 + bar_height, false);

// Power bar fill
var fill_width = (global.power / MAX_POWER) * bar_width;
if (global.power > 50) {
    draw_set_color(c_lime);
} else if (global.power > 25) {
    draw_set_color(c_yellow);
} else {
    draw_set_color(c_red);
}
draw_rectangle(power_x, power_y + 24, power_x + fill_width, power_y + 24 + bar_height, false);

// Power percentage
draw_set_color(c_white);
draw_text(power_x + bar_width + 8, power_y + 22, string(floor(global.power)) + "%");

// ============================================
// TIME DISPLAY (Top right)
// ============================================
draw_set_halign(fa_right);
var time_x = display_get_gui_width() - 32;
var time_y = 32;

draw_set_color(c_white);
draw_text(time_x, time_y, global.hour_display);

// ============================================
// NIGHT DISPLAY (Below time)
// ============================================
draw_text(time_x, time_y + 24, "Night " + string(global.current_night));

// ============================================
// DEBUG INFO
// ============================================
if (global.debug_mode) {
    draw_set_halign(fa_left);
    draw_set_color(c_lime);
    var debug_y = 32;

    draw_text(32, debug_y, "DEBUG MODE (D to toggle)");
    debug_y += 20;
    draw_text(32, debug_y, "J: Jumpscare  K: Archie Door  S: Swifty Door  G: Greeny Door  L: Log  P: Power");
    debug_y += 20;
    draw_text(32, debug_y, "Archie: Pos=" + string(global.archie_position) + " AI=" + string(global.archie_ai_level));
    debug_y += 16;
    draw_text(32, debug_y, "Swifty: Pos=" + string(global.swifty_position) + " AI=" + string(global.swifty_ai_level));
    debug_y += 16;
    draw_text(32, debug_y, "Greeny: Pos=" + string(global.greeny_position) + " AI=" + string(global.greeny_ai_level));
    debug_y += 16;
    draw_text(32, debug_y, "Left Door: " + (global.left_door_closed ? "CLOSED" : "OPEN"));
    debug_y += 16;
    draw_text(32, debug_y, "Right Door: " + (global.right_door_closed ? "CLOSED" : "OPEN"));
    debug_y += 16;
    draw_text(32, debug_y, "Archie at door: " + (global.archie_at_left_door ? "YES" : "NO"));
    debug_y += 16;
    draw_text(32, debug_y, "Swifty at door: " + (global.swifty_at_right_door ? "YES" : "NO"));
}

// Reset draw settings
draw_set_halign(fa_left);
draw_set_color(c_white);

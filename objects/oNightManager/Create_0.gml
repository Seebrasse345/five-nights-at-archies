/// @description Initialize Night Manager

// Clear debug log at start
clear_debug_log();
debug_log("=== NIGHT MANAGER INITIALIZED ===");

// ============================================
// GAME STATE
// ============================================
global.game_state = GAME_STATE.PLAYING;
if (!variable_global_exists("current_night") || global.current_night < 1) {
    global.current_night = 1;
}
global.current_night = clamp(global.current_night, 1, 7); // Which night we're on (1-7)
global.power_out_attack_delay = 0; // For power out sequence

// ============================================
// POWER SYSTEM
// ============================================
global.power = MAX_POWER;
global.power_out = false;
global.power_out_timer = 0;
global.power_out_music_playing = false;

// ============================================
// TIME SYSTEM
// ============================================
global.current_hour = 12; // Start at 12 AM (displayed as 12, then 1, 2, 3, 4, 5, 6)
global.time_elapsed = 0;  // Frames elapsed this night
global.hour_display = "12 AM";

// ============================================
// CAMERA STATE
// ============================================
global.camera_up = false;      // Is camera panel open?
global.current_camera = 0;     // Which camera is selected

// ============================================
// DOOR STATE
// ============================================
global.left_door_closed = false;
global.right_door_closed = false;

// ============================================
// LIGHT STATE
// ============================================
global.left_light_on = false;
global.right_light_on = false;

// ============================================
// ANIMATRONIC POSITIONS
// ============================================
// Each animatronic tracks their current location
global.archie_position = CAM.CAM1_FRONT_DOOR;  // Archie starts at front door
global.swifty_position = CAM.CAM5_COWLI_ROAD;  // Swifty starts at Cowli Road
global.greeny_position = CAM.CAM8B_BACKROOMS;  // Greeny starts in Backrooms

// AI levels for current night
var night_data = global.night_settings[global.current_night - 1];
global.archie_ai_level = clamp_ai_level(night_data.archie_level);
global.swifty_ai_level = clamp_ai_level(night_data.swifty_level);
global.greeny_ai_level = clamp_ai_level(night_data.greeny_level);

// Movement timers (countdown to next movement opportunity)
global.archie_move_timer = ARCHIE_MOVE_INTERVAL;
global.swifty_move_timer = SWIFTY_MOVE_INTERVAL + 30; // Offset to prevent sync
global.greeny_move_timer = GREENY_MOVE_INTERVAL + 60;

// Door wait timers (how long animatronic waits at door before attacking)
global.archie_door_timer = 0;
global.swifty_door_timer = 0;
global.greeny_door_timer = 0;

// Door retreat timers (how long animatronic has been waiting at closed door)
global.archie_door_wait = 0;
global.swifty_door_wait = 0;
global.greeny_door_wait = 0;

// Retreat cooldowns (delay before they can advance again)
global.archie_retreat_cooldown = 0;
global.swifty_retreat_cooldown = 0;
global.greeny_retreat_cooldown = 0;

// Max wait times (set when animatronic arrives at door, stays constant)
global.archie_max_wait = 0;
global.swifty_max_wait = 0;
global.greeny_max_wait = 0;

// ============================================
// ANIMATRONIC AT DOOR FLAGS
// ============================================
global.archie_at_left_door = false;
global.swifty_at_right_door = false;
global.greeny_at_left_door = false;

// ============================================
// JUMPSCARE STATE
// ============================================
global.jumpscare_animatronic = -1;
global.jumpscare_timer = 0;

// ============================================
// DEBUG MODE
// ============================================
global.debug_mode = false;

// ============================================
// AUDIO SYSTEM
// ============================================
global.monitor_loop_sound = -1;  // Track monitor loop sound for stopping
global.random_look_timer = 0;    // Timer for random look sounds
global.random_look_cooldown = 600; // Minimum frames between random sounds (10 sec)
global.office_ambience_handle = -1;
global.office_ambience_position = 0;

// ============================================
// CAMERA SWIVEL STATE
// ============================================
global.cam_swivel_offset = 0;    // Current horizontal offset (-MAX to +MAX)
global.cam_swivel_timer = 0;     // Timer for sine wave motion
global.cam_zoom_factor = 1.0;    // Current zoom level (0.98 to 1.02)

// ============================================
// DOOR VISUALS
// ============================================
if (!instance_exists(oArchieDoor)) {
    instance_create_depth(175, 243, -1, oArchieDoor);
}
if (!instance_exists(oGreenyDoor)) {
    instance_create_depth(175, 243, -1, oGreenyDoor);
}
if (!instance_exists(oSwiftyDoor)) {
    instance_create_depth(814, 245, -1, oSwiftyDoor);
}

// Start office ambience with camera down
start_office_ambience();

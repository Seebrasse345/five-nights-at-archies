/// @description Game Constants and Enums

// ============================================
// CAMERA LOCATIONS
// ============================================
enum CAM {
    CAM1_FRONT_DOOR = 0,      // Front Door - Archie starts here
    CAM2_BENJAMIN = 1,         // Benjamin Huntsman
    CAM3_DEMPSEYS = 2,         // Dempseys
    CAM4_STAIRCASE = 3,        // Staircase
    CAM5_COWLI_ROAD = 4,       // Cowli Road
    CAM6_WESLEY_KITCHEN = 5,   // Wesley Kitchen
    CAM7_MATTHEW_DIM = 6,      // Matthew Dimension
    CAM8A_SWIFTY_VENT = 7,     // Swifty Vent
    CAM8B_BACKROOMS = 8,       // Backrooms
    CAM9_URZIKSTAN = 9,        // Urzikstan
    CAM10_LAUNDRY = 10,        // Laundry Room
    LEFT_DOOR = 11,            // Left hallway (not a camera)
    RIGHT_DOOR = 12,           // Right hallway (not a camera)
    OFFICE = 13                // In the office (attack position)
}

// ============================================
// ANIMATRONIC IDS
// ============================================
enum ANIMATRONIC {
    ARCHIE = 0,
    SWIFTY = 1,
    GREENY = 2
}

// ============================================
// GAME STATES
// ============================================
enum GAME_STATE {
    PLAYING = 0,
    JUMPSCARE = 1,
    GAME_OVER = 2,
    WIN = 3,
    POWER_OUT = 4
}

// ============================================
// NIGHT SETTINGS (difficulty per night)
// ============================================
// AI levels range from 0-20 (0 = inactive, 20 = max aggression)
// Hourly increases are applied in-game (2AM: Archie +1, 3AM/4AM: all +1).
global.night_settings = [
    // Night 1: FNAF 1-style calm start
    { archie_level: 3, swifty_level: 3, greeny_level: 3 },
    // Night 2: Early activity
    { archie_level: 4, swifty_level: 4, greeny_level: 4 },
    // Night 3: All active
    { archie_level: 5, swifty_level: 5, greeny_level: 5 },
    // Night 4: Getting harder
    { archie_level: 7, swifty_level: 8, greeny_level: 8 },
    // Night 5: Full difficulty
    { archie_level: 8, swifty_level: 9, greeny_level: 10 },
    // Night 6: Nightmare mode
    { archie_level: 13, swifty_level: 13, greeny_level: 15 },
    // Night 7: Custom night (set by player)
    { archie_level: 20, swifty_level: 20, greeny_level: 20 }
];

// ============================================
// ANIMATRONIC MOVEMENT PATHS
// ============================================
// Each animatronic has specific cameras they can move through

// Archie's path: Front Door -> Benjamin -> Dempseys -> Staircase -> Left Door -> Office
global.archie_path = [
    CAM.CAM1_FRONT_DOOR,
    CAM.CAM2_BENJAMIN,
    CAM.CAM3_DEMPSEYS,
    CAM.CAM4_STAIRCASE,
    CAM.LEFT_DOOR,
    CAM.OFFICE
];

// Swifty's path: Cowli Road -> Wesley Kitchen -> Matthew Dim -> Swifty Vent -> Right Door -> Office
global.swifty_path = [
    CAM.CAM5_COWLI_ROAD,
    CAM.CAM6_WESLEY_KITCHEN,
    CAM.CAM7_MATTHEW_DIM,
    CAM.CAM8A_SWIFTY_VENT,
    CAM.RIGHT_DOOR,
    CAM.OFFICE
];

// Greeny's path: Backrooms -> Urzikstan -> Dempseys -> Left Door -> Office
global.greeny_path = [
    CAM.CAM8B_BACKROOMS,
    CAM.CAM9_URZIKSTAN,
    CAM.CAM3_DEMPSEYS,
    CAM.LEFT_DOOR,
    CAM.OFFICE
];

// ============================================
// TIMING CONSTANTS
// ============================================
#macro GAME_FPS 60
#macro NIGHT_DURATION_SECONDS 360       // 6 minutes = 1 night (each hour = 60 seconds)
#macro HOUR_DURATION_FRAMES (GAME_FPS * 60) // 60 seconds per hour
#macro ARCHIE_MOVE_INTERVAL (GAME_FPS * 5) // Standard movement pace
#macro SWIFTY_MOVE_INTERVAL (GAME_FPS * 4) // Faster mover
#macro GREENY_MOVE_INTERVAL (GAME_FPS * 6) // Slower mover

// Retreat cooldowns (delay before they can advance again)
#macro ARCHIE_RETREAT_COOLDOWN_MIN (GAME_FPS * 6)
#macro ARCHIE_RETREAT_COOLDOWN_MAX (GAME_FPS * 12)
#macro SWIFTY_RETREAT_COOLDOWN_MIN (GAME_FPS * 4)
#macro SWIFTY_RETREAT_COOLDOWN_MAX (GAME_FPS * 8)
#macro GREENY_RETREAT_COOLDOWN_MIN (GAME_FPS * 8)
#macro GREENY_RETREAT_COOLDOWN_MAX (GAME_FPS * 14)

// ============================================
// AI CHANCE CONSTANTS
// ============================================
#macro AI_MAX_LEVEL 20
#macro AI_MOVE_CHANCE_PER_LEVEL 5 // 5% per AI level, matches FNAF 1 style

// ============================================
// POWER CONSTANTS (based on FNAF 1 drain rates)
// ============================================
// FNAF drain rates per hour: 1 bar=12%, 2 bars=20%, 3 bars=29%, 4 bars=38%
// With 60fps and 60-second hours (3600 frames/hour):
#macro MAX_POWER 100
#macro BASE_POWER_DRAIN 0.0033          // ~12% per hour (1 bar) - idle drain
#macro CAMERA_POWER_DRAIN 0.0022        // +8% per hour when camera is up
#macro DOOR_POWER_DRAIN 0.0025          // +9% per hour per closed door
#macro LIGHT_POWER_DRAIN 0.0015         // +5% per hour per light on
#macro DOOR_WAIT_TIME (GAME_FPS * 5)    // 5 seconds at door before attack
// Power drain examples:
// - Nothing active: 12%/hr -> survive with ~28% left
// - Camera only: 20%/hr -> runs out around 5am
// - Both doors: 30%/hr -> runs out around 3:20am
// - Both doors + camera: 38%/hr -> runs out before 3am

// ============================================
// CAMERA SWIVEL EFFECT CONSTANTS
// ============================================
#macro CAM_SWIVEL_MAX_OFFSET 15       // Max pixels to pan left/right (reduced to prevent edge visibility)
#macro CAM_SWIVEL_SPEED 0.015         // Swivel speed (slightly slower for smoother feel)
#macro CAM_ZOOM_MIN 1.02              // Minimum zoom scale (always slightly zoomed in for buffer)
#macro CAM_ZOOM_MAX 1.04              // Maximum zoom scale (4% zoom in max)
#macro PARALLAX_STATIC_FACTOR 0.3     // Static overlay moves slower than background

// ============================================
// DEBUG LOGGING SYSTEM
// ============================================
#macro DEBUG_LOG_ENABLED true
#macro DEBUG_LOG_FILE "debug_log.txt"

/// @function debug_log(message)
/// @description Logs a message to file and console for debugging
function debug_log(message) {
    if (!DEBUG_LOG_ENABLED) return;

    var timestamp = string(current_hour) + ":" + string(current_minute) + ":" + string(current_second);
    var log_entry = "[" + timestamp + "] " + string(message);

    // Output to console
    show_debug_message(log_entry);

    // Write to file
    var file = file_text_open_append(DEBUG_LOG_FILE);
    if (file != -1) {
        file_text_write_string(file, log_entry);
        file_text_writeln(file);
        file_text_close(file);
    }
}

/// @function debug_log_game_state()
/// @description Logs current game state for debugging
function debug_log_game_state() {
    debug_log("=== GAME STATE ===");
    debug_log("State: " + string(global.game_state) + " | Power: " + string(global.power) + "% | Hour: " + global.hour_display);
    debug_log("Archie: pos=" + string(global.archie_position) + " AI=" + string(global.archie_ai_level) + " atDoor=" + string(global.archie_at_left_door));
    debug_log("Swifty: pos=" + string(global.swifty_position) + " AI=" + string(global.swifty_ai_level) + " atDoor=" + string(global.swifty_at_right_door));
    debug_log("Greeny: pos=" + string(global.greeny_position) + " AI=" + string(global.greeny_ai_level) + " atDoor=" + string(global.greeny_at_left_door));
    debug_log("Doors: L=" + string(global.left_door_closed) + " R=" + string(global.right_door_closed));
}

/// @function get_animatronic_name(anim_id)
/// @description Returns the name of an animatronic
function get_animatronic_name(anim_id) {
    switch (anim_id) {
        case ANIMATRONIC.ARCHIE: return "ARCHIE";
        case ANIMATRONIC.SWIFTY: return "SWIFTY";
        case ANIMATRONIC.GREENY: return "GREENY";
        default: return "UNKNOWN";
    }
}

/// @function get_position_name(pos)
/// @description Returns the name of a position
function get_position_name(pos) {
    switch (pos) {
        case CAM.CAM1_FRONT_DOOR: return "CAM1_FRONT_DOOR";
        case CAM.CAM2_BENJAMIN: return "CAM2_BENJAMIN";
        case CAM.CAM3_DEMPSEYS: return "CAM3_DEMPSEYS";
        case CAM.CAM4_STAIRCASE: return "CAM4_STAIRCASE";
        case CAM.CAM5_COWLI_ROAD: return "CAM5_COWLI_ROAD";
        case CAM.CAM6_WESLEY_KITCHEN: return "CAM6_WESLEY_KITCHEN";
        case CAM.CAM7_MATTHEW_DIM: return "CAM7_MATTHEW_DIM";
        case CAM.CAM8A_SWIFTY_VENT: return "CAM8A_SWIFTY_VENT";
        case CAM.CAM8B_BACKROOMS: return "CAM8B_BACKROOMS";
        case CAM.CAM9_URZIKSTAN: return "CAM9_URZIKSTAN";
        case CAM.CAM10_LAUNDRY: return "CAM10_LAUNDRY";
        case CAM.LEFT_DOOR: return "LEFT_DOOR";
        case CAM.RIGHT_DOOR: return "RIGHT_DOOR";
        case CAM.OFFICE: return "OFFICE";
        default: return "UNKNOWN(" + string(pos) + ")";
    }
}

/// @function position_allows_multi(pos)
/// @description Returns true if multiple animatronics can share a position (combined sprite exists)
function position_allows_multi(pos) {
    switch (pos) {
        case CAM.CAM2_BENJAMIN:
        case CAM.CAM3_DEMPSEYS:
            return true;
    }
    return false;
}

/// @function get_other_animatronic_at_position(pos, anim_id)
/// @description Returns another animatronic at a position, or -1 if none
function get_other_animatronic_at_position(pos, anim_id) {
    if (anim_id != ANIMATRONIC.ARCHIE && global.archie_position == pos) {
        return ANIMATRONIC.ARCHIE;
    }
    if (anim_id != ANIMATRONIC.SWIFTY && global.swifty_position == pos) {
        return ANIMATRONIC.SWIFTY;
    }
    if (anim_id != ANIMATRONIC.GREENY && global.greeny_position == pos) {
        return ANIMATRONIC.GREENY;
    }
    return -1;
}

/// @function get_animatronic_path(anim_id)
/// @description Returns the movement path for the animatronic
function get_animatronic_path(anim_id) {
    switch (anim_id) {
        case ANIMATRONIC.ARCHIE:
            return global.archie_path;
        case ANIMATRONIC.SWIFTY:
            return global.swifty_path;
        case ANIMATRONIC.GREENY:
            return global.greeny_path;
    }
    return [];
}

/// @function get_animatronic_door(anim_id)
/// @description Returns the door position for the animatronic
function get_animatronic_door(anim_id) {
    return (anim_id == ANIMATRONIC.SWIFTY) ? CAM.RIGHT_DOOR : CAM.LEFT_DOOR;
}

/// @function pick_retreat_position(anim_id)
/// @description Picks a random previous location on the animatronic path
function pick_retreat_position(anim_id) {
    var path_array = get_animatronic_path(anim_id);
    var path_len = array_length(path_array);
    if (path_len <= 0) {
        return -1;
    }

    var door_pos = get_animatronic_door(anim_id);
    var door_idx = -1;
    for (var i = 0; i < path_len; i++) {
        if (path_array[i] == door_pos) {
            door_idx = i;
            break;
        }
    }

    if (door_idx <= 0) {
        return path_array[0];
    }

    var candidates = [];
    for (var j = 0; j < door_idx; j++) {
        var pos = path_array[j];
        var other_anim = get_other_animatronic_at_position(pos, anim_id);
        if (other_anim == -1 || position_allows_multi(pos)) {
            array_push(candidates, pos);
        }
    }

    if (array_length(candidates) <= 0) {
        return path_array[door_idx - 1];
    }

    return candidates[irandom(array_length(candidates) - 1)];
}

/// @function enforce_left_door_exclusive(preferred_anim)
/// @description Ensures only one animatronic occupies the left door
function enforce_left_door_exclusive(preferred_anim) {
    if (argument_count < 1) {
        preferred_anim = -1;
    }
    if (global.archie_position != CAM.LEFT_DOOR || global.greeny_position != CAM.LEFT_DOOR) {
        return;
    }

    var keep_archie = false;
    var keep_greeny = false;

    if (preferred_anim == ANIMATRONIC.ARCHIE) {
        keep_archie = true;
    } else if (preferred_anim == ANIMATRONIC.GREENY) {
        keep_greeny = true;
    } else {
        keep_archie = global.archie_at_left_door && !global.greeny_at_left_door;
        keep_greeny = global.greeny_at_left_door && !global.archie_at_left_door;
        if (!keep_archie && !keep_greeny) {
            keep_archie = true;
        }
    }

    if (keep_archie) {
        var greeny_retreat = pick_retreat_position(ANIMATRONIC.GREENY);
        if (greeny_retreat == -1) {
            greeny_retreat = CAM.CAM3_DEMPSEYS;
        }
        debug_log("Left door conflict: GREENY pushed back to " + get_position_name(greeny_retreat));
        global.greeny_position = greeny_retreat;
        global.greeny_at_left_door = false;
        global.greeny_door_timer = 0;
        global.greeny_door_wait = 0;
        global.greeny_max_wait = 0;
        global.greeny_retreat_cooldown = irandom_range(GREENY_RETREAT_COOLDOWN_MIN, GREENY_RETREAT_COOLDOWN_MAX);
        global.greeny_move_timer = GREENY_MOVE_INTERVAL + irandom(GAME_FPS * 2);
    } else {
        var archie_retreat = pick_retreat_position(ANIMATRONIC.ARCHIE);
        if (archie_retreat == -1) {
            archie_retreat = CAM.CAM4_STAIRCASE;
        }
        debug_log("Left door conflict: ARCHIE pushed back to " + get_position_name(archie_retreat));
        global.archie_position = archie_retreat;
        global.archie_at_left_door = false;
        global.archie_door_timer = 0;
        global.archie_door_wait = 0;
        global.archie_max_wait = 0;
        global.archie_retreat_cooldown = irandom_range(ARCHIE_RETREAT_COOLDOWN_MIN, ARCHIE_RETREAT_COOLDOWN_MAX);
        global.archie_move_timer = ARCHIE_MOVE_INTERVAL + irandom(GAME_FPS * 2);
    }

    update_current_camera();
}

// ============================================
// GAME FUNCTIONS
// ============================================

/// @function clamp_ai_level(level)
/// @description Clamps an AI level to the supported range
function clamp_ai_level(level) {
    return clamp(level, 0, AI_MAX_LEVEL);
}

/// @function roll_ai_move(ai_level)
/// @description Returns true if an animatronic should move this opportunity
function roll_ai_move(ai_level) {
    var level = clamp_ai_level(ai_level);
    return irandom(99) < level * AI_MOVE_CHANCE_PER_LEVEL;
}

/// @function apply_hourly_ai_increase(hour)
/// @description Applies FNAF-style AI increases at specific hours
function apply_hourly_ai_increase(hour) {
    var archie_inc = 0;
    var swifty_inc = 0;
    var greeny_inc = 0;

    if (hour == 2) {
        archie_inc = 1;
    }
    if (hour == 3 || hour == 4) {
        archie_inc += 1;
        swifty_inc += 1;
        greeny_inc += 1;
    }

    if (archie_inc + swifty_inc + greeny_inc <= 0) {
        return;
    }

    global.archie_ai_level = clamp_ai_level(global.archie_ai_level + archie_inc);
    global.swifty_ai_level = clamp_ai_level(global.swifty_ai_level + swifty_inc);
    global.greeny_ai_level = clamp_ai_level(global.greeny_ai_level + greeny_inc);

    debug_log("AI increased @ " + string(hour) + "AM: Archie+" + string(archie_inc) + " Swifty+" + string(swifty_inc) + " Greeny+" + string(greeny_inc));
}

/// @function move_animatronic(animatronic_id)
/// @description Moves an animatronic to the next position in their path
function move_animatronic(anim_id) {
    var current_pos, path_array;
    var anim_name = get_animatronic_name(anim_id);

    switch (anim_id) {
        case ANIMATRONIC.ARCHIE:
            current_pos = global.archie_position;
            path_array = global.archie_path;
            break;
        case ANIMATRONIC.SWIFTY:
            current_pos = global.swifty_position;
            path_array = global.swifty_path;
            break;
        case ANIMATRONIC.GREENY:
            current_pos = global.greeny_position;
            path_array = global.greeny_path;
            break;
        default:
            debug_log("ERROR: Invalid animatronic ID: " + string(anim_id));
            return;
    }

    // Don't move if already at door - retreat/attack logic handles that
    if (current_pos == CAM.LEFT_DOOR || current_pos == CAM.RIGHT_DOOR) {
        return;
    }

    // Find current position in path
    var idx = -1;
    for (var i = 0; i < array_length(path_array); i++) {
        if (path_array[i] == current_pos) {
            idx = i;
            break;
        }
    }

    // Move to next position
    if (idx >= 0 && idx < array_length(path_array) - 1) {
        var new_pos = path_array[idx + 1];
        var old_pos_name = get_position_name(current_pos);
        var new_pos_name = get_position_name(new_pos);

        var other_anim = get_other_animatronic_at_position(new_pos, anim_id);
        if (other_anim != -1 && !position_allows_multi(new_pos)) {
            debug_log(anim_name + " blocked: " + new_pos_name + " occupied by " + get_animatronic_name(other_anim));
            return;
        }

        switch (anim_id) {
            case ANIMATRONIC.ARCHIE:
                global.archie_position = new_pos;
                break;
            case ANIMATRONIC.SWIFTY:
                global.swifty_position = new_pos;
                break;
            case ANIMATRONIC.GREENY:
                global.greeny_position = new_pos;
                break;
        }

        debug_log(anim_name + " MOVED: " + old_pos_name + " -> " + new_pos_name);

        // Update camera display if camera is up (so player sees animatronic in new position)
        update_current_camera();

        // Check if animatronic reached the door
        if (new_pos == CAM.LEFT_DOOR || new_pos == CAM.RIGHT_DOOR) {
            debug_log("*** " + anim_name + " IS AT THE DOOR! ***");
        }
    } else {
        debug_log(anim_name + " cannot move - idx=" + string(idx) + " pos=" + string(current_pos));
    }
}

/// @function trigger_jumpscare(animatronic_id)
/// @description Triggers a jumpscare for the specified animatronic
function trigger_jumpscare(anim_id) {
    var anim_name = get_animatronic_name(anim_id);
    debug_log("!!! JUMPSCARE TRIGGERED BY " + anim_name + " !!!");

    // Prevent duplicate jumpscares
    if (global.game_state == GAME_STATE.JUMPSCARE) {
        debug_log("Jumpscare already in progress, ignoring");
        return;
    }

    global.game_state = GAME_STATE.JUMPSCARE;
    global.jumpscare_animatronic = anim_id;
    global.jumpscare_timer = 0;

    // Create jumpscare object
    if (object_exists(oJumpscare)) {
        instance_create_depth(0, 0, -2000, oJumpscare);
        debug_log("oJumpscare instance created");
    } else {
        debug_log("ERROR: oJumpscare object does not exist!");
    }
}

/// @function start_office_ambience()
/// @description Starts or resumes the office ambience sound
function start_office_ambience() {
    if (!audio_exists(snd_office_ambience)) {
        return;
    }

    if (global.office_ambience_handle != -1 && audio_is_playing(global.office_ambience_handle)) {
        return;
    }

    global.office_ambience_handle = audio_play_sound(snd_office_ambience, 1, true);
    if (global.office_ambience_handle != -1 && global.office_ambience_position > 0) {
        audio_sound_set_track_position(global.office_ambience_handle, global.office_ambience_position);
    }
}

/// @function stop_office_ambience()
/// @description Stops the office ambience and remembers its track position
function stop_office_ambience() {
    if (global.office_ambience_handle != -1 && audio_is_playing(global.office_ambience_handle)) {
        var pos = audio_sound_get_track_position(global.office_ambience_handle);
        if (pos >= 0) {
            global.office_ambience_position = pos;
        }
        audio_stop_sound(global.office_ambience_handle);
    }
    global.office_ambience_handle = -1;
}

/// @function handle_power_out()
/// @description Handles the power out sequence
function handle_power_out() {
    global.power_out_timer++;

    // Set the attack delay once when power first goes out
    if (!variable_global_exists("power_out_attack_delay") || global.power_out_attack_delay == 0) {
        global.power_out_attack_delay = GAME_FPS * (5 + irandom(15));
        debug_log("Power out! Attack will happen in " + string(global.power_out_attack_delay / GAME_FPS) + " seconds");
    }

    if (global.power_out_timer >= global.power_out_attack_delay) {
        debug_log("Power out attack triggered!");
        // Archie comes from the left door (force exclusivity)
        if (global.greeny_position == CAM.LEFT_DOOR) {
            global.greeny_position = CAM.CAM3_DEMPSEYS;
            global.greeny_at_left_door = false;
            global.greeny_door_timer = 0;
            global.greeny_door_wait = 0;
            global.greeny_max_wait = 0;
            global.greeny_retreat_cooldown = irandom_range(GREENY_RETREAT_COOLDOWN_MIN, GREENY_RETREAT_COOLDOWN_MAX);
            global.greeny_move_timer = GREENY_MOVE_INTERVAL + irandom(GAME_FPS * 2);
        }
        global.archie_position = CAM.LEFT_DOOR;
        trigger_jumpscare(ANIMATRONIC.ARCHIE);
    }
}

/// @function clear_debug_log()
/// @description Clears the debug log file
function clear_debug_log() {
    var file = file_text_open_write(DEBUG_LOG_FILE);
    if (file != -1) {
        file_text_write_string(file, "=== DEBUG LOG STARTED ===");
        file_text_writeln(file);
        file_text_close(file);
    }
}

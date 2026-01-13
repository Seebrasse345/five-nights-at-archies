/// @description Main Game Loop

// Log state every 5 seconds (300 frames)
if (global.time_elapsed mod 300 == 0 && global.time_elapsed > 0) {
    debug_log_game_state();
}

// Only run if game is in playing state
if (global.game_state != GAME_STATE.PLAYING) {
    // Handle power out sequence
    if (global.game_state == GAME_STATE.POWER_OUT) {
        handle_power_out();
    }
    exit;
}

// ============================================
// TIME PROGRESSION
// ============================================
global.time_elapsed++;

// Update hour display
var hours_passed = floor(global.time_elapsed / HOUR_DURATION_FRAMES);
global.current_hour = 12 + hours_passed;
if (global.current_hour > 12) {
    global.current_hour -= 12;
}

// Track previous hour for logging
var prev_hour = global.hour_display;

// Update hour display string
if (global.current_hour == 12 && hours_passed == 0) {
    global.hour_display = "12 AM";
} else if (global.current_hour == 6 && hours_passed >= 6) {
    global.hour_display = "6 AM";
    // WIN CONDITION
    debug_log("*** 6 AM REACHED - YOU WIN! ***");
    global.game_state = GAME_STATE.WIN;
    room_goto(rmWin);
    exit;
} else {
    global.hour_display = string(global.current_hour) + " AM";
}

// Log hour changes
if (prev_hour != global.hour_display) {
    debug_log("Hour changed: " + global.hour_display);
}

// ============================================
// POWER DRAIN
// ============================================
if (!global.power_out) {
    // Base drain
    var drain = BASE_POWER_DRAIN;

    // Camera drain
    if (global.camera_up) {
        drain += CAMERA_POWER_DRAIN;
    }

    // Door drain
    if (global.left_door_closed) {
        drain += DOOR_POWER_DRAIN;
    }
    if (global.right_door_closed) {
        drain += DOOR_POWER_DRAIN;
    }

    // Light drain
    if (global.left_light_on) {
        drain += LIGHT_POWER_DRAIN;
    }
    if (global.right_light_on) {
        drain += LIGHT_POWER_DRAIN;
    }

    // Apply drain
    global.power -= drain;

    // Check for power out
    if (global.power <= 0) {
        global.power = 0;
        global.power_out = true;
        global.game_state = GAME_STATE.POWER_OUT;
        global.power_out_timer = 0;
        global.power_out_attack_delay = 0; // Reset so it gets recalculated

        debug_log("*** POWER OUT! ***");

        // Force open doors and turn off lights
        global.left_door_closed = false;
        global.right_door_closed = false;
        global.left_light_on = false;
        global.right_light_on = false;
        global.camera_up = false;
    }
}

// ============================================
// ANIMATRONIC AI - ARCHIE
// ============================================
if (global.archie_ai_level > 0) {
    global.archie_move_timer--;

    if (global.archie_move_timer <= 0) {
        global.archie_move_timer = MOVEMENT_CHECK_INTERVAL;

        // Movement opportunity - roll against AI level
        var move_chance = irandom(20);
        if (move_chance < global.archie_ai_level) {
            // Archie tries to move
            move_animatronic(ANIMATRONIC.ARCHIE);
        }
    }

    // Check if Archie is at the door
    if (global.archie_position == CAM.LEFT_DOOR) {
        if (!global.archie_at_left_door) {
            debug_log("ARCHIE arrived at LEFT DOOR");
        }
        global.archie_at_left_door = true;

        // If door is open, start attack timer
        if (!global.left_door_closed) {
            global.archie_door_timer++;
            if (global.archie_door_timer == 1) {
                debug_log("ARCHIE attack timer started (door open)");
            }
            if (global.archie_door_timer >= DOOR_WAIT_TIME) {
                // ATTACK!
                debug_log("ARCHIE ATTACK - door was open for " + string(DOOR_WAIT_TIME/GAME_FPS) + " seconds");
                trigger_jumpscare(ANIMATRONIC.ARCHIE);
            }
        } else {
            // Door is closed, reset timer and eventually retreat
            if (global.archie_door_timer > 0) {
                debug_log("ARCHIE attack timer reset (door closed)");
            }
            global.archie_door_timer = 0;

            // Small chance to retreat if door stays closed
            if (irandom(100) < 5) {
                debug_log("ARCHIE retreated back to staircase");
                global.archie_position = CAM.CAM4_STAIRCASE;
                global.archie_at_left_door = false;
            }
        }
    } else {
        global.archie_at_left_door = false;
        global.archie_door_timer = 0;
    }
}

// ============================================
// ANIMATRONIC AI - SWIFTY
// ============================================
if (global.swifty_ai_level > 0) {
    global.swifty_move_timer--;

    if (global.swifty_move_timer <= 0) {
        global.swifty_move_timer = MOVEMENT_CHECK_INTERVAL;

        var move_chance = irandom(20);
        if (move_chance < global.swifty_ai_level) {
            move_animatronic(ANIMATRONIC.SWIFTY);
        }
    }

    // Check if Swifty is at the door
    if (global.swifty_position == CAM.RIGHT_DOOR) {
        if (!global.swifty_at_right_door) {
            debug_log("SWIFTY arrived at RIGHT DOOR");
        }
        global.swifty_at_right_door = true;

        if (!global.right_door_closed) {
            global.swifty_door_timer++;
            if (global.swifty_door_timer == 1) {
                debug_log("SWIFTY attack timer started (door open)");
            }
            if (global.swifty_door_timer >= DOOR_WAIT_TIME) {
                debug_log("SWIFTY ATTACK - door was open for " + string(DOOR_WAIT_TIME/GAME_FPS) + " seconds");
                trigger_jumpscare(ANIMATRONIC.SWIFTY);
            }
        } else {
            if (global.swifty_door_timer > 0) {
                debug_log("SWIFTY attack timer reset (door closed)");
            }
            global.swifty_door_timer = 0;
            if (irandom(100) < 5) {
                debug_log("SWIFTY retreated back to vent");
                global.swifty_position = CAM.CAM8A_SWIFTY_VENT;
                global.swifty_at_right_door = false;
            }
        }
    } else {
        global.swifty_at_right_door = false;
        global.swifty_door_timer = 0;
    }
}

// ============================================
// ANIMATRONIC AI - GREENY
// ============================================
if (global.greeny_ai_level > 0) {
    global.greeny_move_timer--;

    if (global.greeny_move_timer <= 0) {
        global.greeny_move_timer = MOVEMENT_CHECK_INTERVAL;

        var move_chance = irandom(20);
        if (move_chance < global.greeny_ai_level) {
            move_animatronic(ANIMATRONIC.GREENY);
        }
    }

    // Check if Greeny is at the door (same door as Archie)
    if (global.greeny_position == CAM.LEFT_DOOR) {
        if (!global.greeny_at_left_door) {
            debug_log("GREENY arrived at LEFT DOOR");
        }
        global.greeny_at_left_door = true;

        if (!global.left_door_closed) {
            global.greeny_door_timer++;
            if (global.greeny_door_timer == 1) {
                debug_log("GREENY attack timer started (door open)");
            }
            if (global.greeny_door_timer >= DOOR_WAIT_TIME) {
                debug_log("GREENY ATTACK - door was open for " + string(DOOR_WAIT_TIME/GAME_FPS) + " seconds");
                trigger_jumpscare(ANIMATRONIC.GREENY);
            }
        } else {
            if (global.greeny_door_timer > 0) {
                debug_log("GREENY attack timer reset (door closed)");
            }
            global.greeny_door_timer = 0;
            if (irandom(100) < 5) {
                debug_log("GREENY retreated back to Dempseys");
                global.greeny_position = CAM.CAM3_DEMPSEYS;
                global.greeny_at_left_door = false;
            }
        }
    } else {
        global.greeny_at_left_door = false;
        global.greeny_door_timer = 0;
    }
}

// ============================================
// DEBUG CONTROLS
// ============================================
// D - Toggle debug display
if (keyboard_check_pressed(ord("D"))) {
    global.debug_mode = !global.debug_mode;
    debug_log("Debug mode: " + (global.debug_mode ? "ON" : "OFF"));
}

// J - Force jumpscare (debug only)
if (global.debug_mode && keyboard_check_pressed(ord("J"))) {
    debug_log("DEBUG: Forcing Archie jumpscare");
    trigger_jumpscare(ANIMATRONIC.ARCHIE);
}

// K - Move Archie to door (debug only)
if (global.debug_mode && keyboard_check_pressed(ord("K"))) {
    debug_log("DEBUG: Moving Archie to left door");
    global.archie_position = CAM.LEFT_DOOR;
}

// L - Log current state
if (keyboard_check_pressed(ord("L"))) {
    debug_log_game_state();
}

// P - Drain power to 10% (debug only)
if (global.debug_mode && keyboard_check_pressed(ord("P"))) {
    debug_log("DEBUG: Draining power to 10%");
    global.power = 10;
}

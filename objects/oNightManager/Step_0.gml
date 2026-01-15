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
    apply_hourly_ai_increase(global.current_hour);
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

        // Physically open the doors (change door objects to open state)
        with (oG_Door_Closed1) { action_change_object(oG_Door_Opening1, 1); }
        with (oG_Door_Closing1) { action_change_object(oG_Door_Opening1, 1); }
        with (oG_Door_Closed2) { action_change_object(oG_Door_Opening2, 1); }
        with (oG_Door_Closing2) { action_change_object(oG_Door_Opening2, 1); }

        // Stop monitor loop sound if playing
        if (global.monitor_loop_sound != -1 && audio_is_playing(global.monitor_loop_sound)) {
            audio_stop_sound(global.monitor_loop_sound);
            global.monitor_loop_sound = -1;
        }

        // Skip further AI processing this frame after power out
        exit;
    }
}

// ============================================
// RANDOM CAMERA SOUNDS
// ============================================
// Only play random sounds when camera is up
if (global.camera_up) {
    // Decrement cooldown timer
    if (global.random_look_timer > 0) {
        global.random_look_timer--;
    }

    // Small chance to play a random look sound (0.01% per frame when cooldown is 0)
    if (global.random_look_timer <= 0 && irandom(9999) == 0) {
        // Randomly pick which sound to play
        if (irandom(1) == 0) {
            if (audio_exists(snd_random_look1)) {
                audio_play_sound(snd_random_look1, 4, false);
            }
        } else {
            if (audio_exists(snd_random_look2)) {
                audio_play_sound(snd_random_look2, 4, false);
            }
        }
        // Reset cooldown (5-10 seconds minimum between sounds)
        global.random_look_timer = global.random_look_cooldown + irandom(300);
    }
}

// Ensure only one animatronic occupies the left door
enforce_left_door_exclusive();

// ============================================
// ANIMATRONIC AI - ARCHIE
// ============================================
if (global.archie_ai_level > 0) {
    if (global.archie_retreat_cooldown > 0) {
        global.archie_retreat_cooldown--;
    } else {
        global.archie_move_timer--;

        if (global.archie_move_timer <= 0) {
            global.archie_move_timer = ARCHIE_MOVE_INTERVAL;

            // Movement opportunity - 5% per AI level
            if (roll_ai_move(global.archie_ai_level)) {
                move_animatronic(ANIMATRONIC.ARCHIE);
            }
        }
    }

    // Check if Archie is at the door
    if (global.archie_position == CAM.LEFT_DOOR) {
        if (!global.archie_at_left_door) {
            debug_log("ARCHIE arrived at LEFT DOOR");
            global.archie_door_wait = 0;
            global.archie_max_wait = GAME_FPS * (10 + irandom(10)); // Set max wait once on arrival
            debug_log("ARCHIE max wait set to " + string(global.archie_max_wait / GAME_FPS) + " seconds");
        }
        global.archie_at_left_door = true;

        // If door is open, start attack timer
        if (!global.left_door_closed) {
            global.archie_door_timer++;
            global.archie_door_wait = 0;
            if (global.archie_door_timer == 1) {
                debug_log("ARCHIE attack timer started (door open)");
            }
            if (global.archie_door_timer >= DOOR_WAIT_TIME) {
                debug_log("ARCHIE ATTACK - door was open for " + string(DOOR_WAIT_TIME/GAME_FPS) + " seconds");
                trigger_jumpscare(ANIMATRONIC.ARCHIE);
            }
        } else {
            // Door is closed, reset attack timer and wait for retreat
            if (global.archie_door_timer > 0) {
                debug_log("ARCHIE attack timer reset (door closed)");
            }
            global.archie_door_timer = 0;
            global.archie_door_wait++;

            // Retreat logic - chance increases over time, guaranteed after max wait
            var wait_seconds = global.archie_door_wait / GAME_FPS;
            var retreat_chance = min(5 + floor(wait_seconds * 2), 50);
            var can_roll_retreat = (global.archie_door_wait >= GAME_FPS * 2) && (global.archie_door_wait mod GAME_FPS == 0);

            if (global.archie_door_wait >= global.archie_max_wait || (can_roll_retreat && irandom(100) < retreat_chance)) {
                var archie_retreat = pick_retreat_position(ANIMATRONIC.ARCHIE);
                if (archie_retreat == -1) {
                    archie_retreat = CAM.CAM4_STAIRCASE;
                }
                debug_log("ARCHIE retreated back to " + get_position_name(archie_retreat) + " (waited " + string(wait_seconds) + "s)");
                global.archie_position = archie_retreat;
                global.archie_retreat_cooldown = irandom_range(ARCHIE_RETREAT_COOLDOWN_MIN, ARCHIE_RETREAT_COOLDOWN_MAX);
                global.archie_move_timer = ARCHIE_MOVE_INTERVAL + irandom(GAME_FPS * 2);
                update_current_camera();
                global.archie_at_left_door = false;
                global.archie_door_wait = 0;
                global.archie_max_wait = 0;
            }
        }
    } else {
        global.archie_at_left_door = false;
        global.archie_door_timer = 0;
        global.archie_door_wait = 0;
        global.archie_max_wait = 0;
    }
}

// ============================================
// ANIMATRONIC AI - SWIFTY
// ============================================
if (global.swifty_ai_level > 0) {
    if (global.swifty_retreat_cooldown > 0) {
        global.swifty_retreat_cooldown--;
    } else {
        // Swifty slows when the camera is up, and fully stalls if you're watching his vent.
        var swifty_watched = global.camera_up && (global.current_camera == CAM.CAM8A_SWIFTY_VENT);
        var swifty_timer_tick = 1;

        if (global.camera_up) {
            swifty_timer_tick = 0.5;
        }
        if (swifty_watched) {
            swifty_timer_tick = 0;
        }

        if (swifty_timer_tick > 0) {
            global.swifty_move_timer -= swifty_timer_tick;
        }

        if (global.swifty_move_timer <= 0) {
            global.swifty_move_timer = SWIFTY_MOVE_INTERVAL;
            if (!swifty_watched && roll_ai_move(global.swifty_ai_level)) {
                move_animatronic(ANIMATRONIC.SWIFTY);
            }
        }
    }

    // Check if Swifty is at the door
    if (global.swifty_position == CAM.RIGHT_DOOR) {
        if (!global.swifty_at_right_door) {
            debug_log("SWIFTY arrived at RIGHT DOOR");
            global.swifty_door_wait = 0;
            global.swifty_max_wait = GAME_FPS * (8 + irandom(8)); // Set max wait once on arrival
        }
        global.swifty_at_right_door = true;

        if (!global.right_door_closed) {
            global.swifty_door_timer++;
            global.swifty_door_wait = 0;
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
            global.swifty_door_wait++;

            // Retreat logic - Swifty is faster/more impatient
            var wait_seconds = global.swifty_door_wait / GAME_FPS;
            var retreat_chance = min(8 + floor(wait_seconds * 3), 60); // Higher base, faster increase
            var can_roll_retreat = (global.swifty_door_wait >= GAME_FPS * 2) && (global.swifty_door_wait mod GAME_FPS == 0);

            if (global.swifty_door_wait >= global.swifty_max_wait || (can_roll_retreat && irandom(100) < retreat_chance)) {
                var swifty_retreat = pick_retreat_position(ANIMATRONIC.SWIFTY);
                if (swifty_retreat == -1) {
                    swifty_retreat = CAM.CAM8A_SWIFTY_VENT;
                }
                debug_log("SWIFTY retreated back to " + get_position_name(swifty_retreat) + " (waited " + string(wait_seconds) + "s)");
                global.swifty_position = swifty_retreat;
                global.swifty_retreat_cooldown = irandom_range(SWIFTY_RETREAT_COOLDOWN_MIN, SWIFTY_RETREAT_COOLDOWN_MAX);
                global.swifty_move_timer = SWIFTY_MOVE_INTERVAL + irandom(GAME_FPS * 2);
                update_current_camera(); // Update camera to show new position
                global.swifty_at_right_door = false;
                global.swifty_door_wait = 0;
                global.swifty_max_wait = 0;
            }
        }
    } else {
        global.swifty_at_right_door = false;
        global.swifty_door_timer = 0;
        global.swifty_door_wait = 0;
        global.swifty_max_wait = 0;
    }
}

// ============================================
// ANIMATRONIC AI - GREENY
// ============================================
if (global.greeny_ai_level > 0) {
    if (global.greeny_retreat_cooldown > 0) {
        global.greeny_retreat_cooldown--;
    } else {
        global.greeny_move_timer--;

        if (global.greeny_move_timer <= 0) {
            global.greeny_move_timer = GREENY_MOVE_INTERVAL;

            if (roll_ai_move(global.greeny_ai_level)) {
                // Greeny lingers at Dempseys more often
                var linger = (global.greeny_position == CAM.CAM3_DEMPSEYS) && (irandom(1) == 0);
                if (!linger) {
                    move_animatronic(ANIMATRONIC.GREENY);
                }
            }
        }
    }

    // Check if Greeny is at the door (same door as Archie)
    if (global.greeny_position == CAM.LEFT_DOOR) {
        if (!global.greeny_at_left_door) {
            debug_log("GREENY arrived at LEFT DOOR");
            global.greeny_door_wait = 0;
            global.greeny_max_wait = GAME_FPS * (12 + irandom(12)); // Set max wait once on arrival
        }
        global.greeny_at_left_door = true;

        if (!global.left_door_closed) {
            global.greeny_door_timer++;
            global.greeny_door_wait = 0;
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
            global.greeny_door_wait++;

            // Retreat logic - Greeny is slower/more patient
            var wait_seconds = global.greeny_door_wait / GAME_FPS;
            var retreat_chance = min(3 + floor(wait_seconds * 1.5), 40); // Lower base, slower increase
            var can_roll_retreat = (global.greeny_door_wait >= GAME_FPS * 2) && (global.greeny_door_wait mod GAME_FPS == 0);

            if (global.greeny_door_wait >= global.greeny_max_wait || (can_roll_retreat && irandom(100) < retreat_chance)) {
                var greeny_retreat = pick_retreat_position(ANIMATRONIC.GREENY);
                if (greeny_retreat == -1) {
                    greeny_retreat = CAM.CAM3_DEMPSEYS;
                }
                debug_log("GREENY retreated back to " + get_position_name(greeny_retreat) + " (waited " + string(wait_seconds) + "s)");
                global.greeny_position = greeny_retreat;
                global.greeny_retreat_cooldown = irandom_range(GREENY_RETREAT_COOLDOWN_MIN, GREENY_RETREAT_COOLDOWN_MAX);
                global.greeny_move_timer = GREENY_MOVE_INTERVAL + irandom(GAME_FPS * 2);
                update_current_camera(); // Update camera to show new position
                global.greeny_at_left_door = false;
                global.greeny_door_wait = 0;
                global.greeny_max_wait = 0;
            }
        }
    } else {
        global.greeny_at_left_door = false;
        global.greeny_door_timer = 0;
        global.greeny_door_wait = 0;
        global.greeny_max_wait = 0;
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
    global.archie_at_left_door = false;
    global.archie_door_timer = 0;
    global.archie_door_wait = 0;
    global.archie_max_wait = 0;
    enforce_left_door_exclusive(ANIMATRONIC.ARCHIE);
}

// S - Move Swifty to right door (debug only)
if (global.debug_mode && keyboard_check_pressed(ord("S"))) {
    debug_log("DEBUG: Moving Swifty to right door");
    global.swifty_position = CAM.RIGHT_DOOR;
    global.swifty_at_right_door = false;
    global.swifty_door_timer = 0;
    global.swifty_door_wait = 0;
    global.swifty_max_wait = 0;
}

// G - Move Greeny to left door (debug only)
if (global.debug_mode && keyboard_check_pressed(ord("G"))) {
    debug_log("DEBUG: Moving Greeny to left door");
    global.greeny_position = CAM.LEFT_DOOR;
    global.greeny_at_left_door = false;
    global.greeny_door_timer = 0;
    global.greeny_door_wait = 0;
    global.greeny_max_wait = 0;
    enforce_left_door_exclusive(ANIMATRONIC.GREENY);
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

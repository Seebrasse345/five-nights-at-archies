/// @description Animate Jumpscare

scare_timer++;

// Log progress every 30 frames
if (scare_timer mod 30 == 0) {
    debug_log("Jumpscare timer: " + string(scare_timer) + "/" + string(scare_duration));
}

// Calculate progress (0 to 1)
var progress = scare_timer / scare_duration;
progress = clamp(progress, 0, 1);

// Ease-out effect for rushing towards player
var ease_progress = 1 - power(1 - progress, 3);

// Scale increases as animatronic rushes towards you
current_scale = lerp(scale_start, scale_end, ease_progress);

// Screen shake
if (progress < 0.8) {
    scare_x = (display_get_gui_width() / 2) + irandom_range(-shake_intensity, shake_intensity);
    scare_y = (display_get_gui_height() / 2) + irandom_range(-shake_intensity, shake_intensity);

    // Shake gets more intense
    shake_intensity = 20 + (progress * 30);
}

// When animation is done, go to game over
if (scare_timer >= scare_duration) {
    debug_log("Jumpscare complete - GAME OVER");
    global.game_state = GAME_STATE.GAME_OVER;

    // Go to game over room or restart
    // For now, just restart the night
    alarm[0] = 60; // Wait 1 second then restart
}

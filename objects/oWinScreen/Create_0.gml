/// @description Win Screen Init - 6 AM!

debug_log("WIN! Player survived Night " + string(global.current_night));

// Timer before allowing continue
continue_delay = 180; // 3 seconds to celebrate
can_continue = false;

// Fade in effect
alpha = 0;
fade_speed = 0.015;

// "6 AM" chime effect timer
chime_played = false;

// Stop all sounds
audio_stop_all();

// Play victory sound (6 AM chime)
if (audio_exists(snd_victory)) {
    audio_play_sound(snd_victory, 10, false);
    chime_played = true;
}

// Celebration timer for visual effects
celebrate_timer = 0;

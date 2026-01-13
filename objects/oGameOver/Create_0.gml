/// @description Game Over Screen Init

debug_log("Game Over screen initialized");

// Timer before allowing restart
restart_delay = 120; // 2 seconds
can_restart = false;

// Fade in effect
alpha = 0;
fade_speed = 0.02;

// Stop all sounds
audio_stop_all();

// Can't use camera when power is out
if (global.power_out) {
    exit;
}

// Pause office ambience while camera is up
stop_office_ambience();

action_create_object(oC_CamFlip_Up, 0, 0);
action_change_object(oC_CamBar_Still, 1);

// Play monitor up sound
if (audio_exists(snd_monitor_up)) {
    audio_play_sound(snd_monitor_up, 5, false);
}

// Start the looping monitor ambient sound
if (audio_exists(snd_monitor_loop)) {
    // Stop any existing loop first
    if (global.monitor_loop_sound != -1 && audio_is_playing(global.monitor_loop_sound)) {
        audio_stop_sound(global.monitor_loop_sound);
    }
    global.monitor_loop_sound = audio_play_sound(snd_monitor_loop, 3, true);
}

// Set camera up flag
global.camera_up = true;

// Initialize swivel effect (reset to center)
reset_camera_swivel();

// Refresh camera feed after being down so anim changes aren't stale
update_current_camera();

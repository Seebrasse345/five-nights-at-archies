action_create_object(oC_CamFlip_Down, 0, 0);
//Return to Office.
__view_set( e__VW.XView, 0, 0 )
__view_set( e__VW.YView, 0, 0 )

// Play monitor down sound
if (audio_exists(snd_monitor_down)) {
    audio_play_sound(snd_monitor_down, 5, false);
}

// Stop the looping monitor ambient sound
if (global.monitor_loop_sound != -1 && audio_is_playing(global.monitor_loop_sound)) {
    audio_stop_sound(global.monitor_loop_sound);
    global.monitor_loop_sound = -1;
}

// Set camera down flag
global.camera_up = false;

// Reset swivel and restore positions
reset_camera_swivel();
with (oC_CamScreen) {
    x = base_x;
    y = base_y;
}
with (oC_CamStatic) {
    x = base_x;
    y = base_y;
}

// Resume office ambience when back in the room
start_office_ambience();


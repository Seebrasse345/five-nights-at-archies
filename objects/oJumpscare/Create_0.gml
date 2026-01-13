/// @description Initialize Jumpscare

debug_log("oJumpscare Create - Animatronic: " + string(global.jumpscare_animatronic));

// Animation properties
scare_timer = 0;
scare_duration = 90; // 1.5 seconds at 60fps
shake_intensity = 20;

// Starting values for rush effect
scale_start = 0.3;
scale_end = 2.5;
current_scale = scale_start;

// Screen position (centered)
scare_x = display_get_gui_width() / 2;
scare_y = display_get_gui_height() / 2;

// Determine which sprite to use based on animatronic
switch (global.jumpscare_animatronic) {
    case ANIMATRONIC.ARCHIE:
        // Use Archie door sprite for jumpscare
        jumpscare_sprite = sR_ArchieDoor;
        debug_log("Using Archie jumpscare sprite");
        break;
    case ANIMATRONIC.SWIFTY:
        // Use Swifty sprite - pick one of the vent ones
        jumpscare_sprite = sR_SwiftyVent_Swifty2;
        debug_log("Using Swifty jumpscare sprite");
        break;
    case ANIMATRONIC.GREENY:
        // Use Greeny door sprite
        jumpscare_sprite = sR_GreenyDoor;
        debug_log("Using Greeny jumpscare sprite");
        break;
    default:
        jumpscare_sprite = sR_ArchieDoor;
        debug_log("Using default (Archie) jumpscare sprite");
        break;
}

// Verify sprite exists
if (!sprite_exists(jumpscare_sprite)) {
    debug_log("ERROR: Jumpscare sprite does not exist!");
} else {
    debug_log("Jumpscare sprite size: " + string(sprite_get_width(jumpscare_sprite)) + "x" + string(sprite_get_height(jumpscare_sprite)));
}

// Stop any other audio FIRST
audio_stop_all();

// Then play jumpscare sound
if (audio_exists(snd_jumpscare)) {
    audio_play_sound(snd_jumpscare, 10, false);
    debug_log("Playing jumpscare sound");
} else {
    debug_log("WARNING: snd_jumpscare does not exist!");
}

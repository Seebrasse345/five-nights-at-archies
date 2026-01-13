// Can't close doors when power is out
if (global.power_out) {
    exit;
}

with (oG_Door_Open1) {
action_change_object(oG_Door_Closing1, 1);
}
with (oG_Door_Opening1) {
action_change_object(oG_Door_Closing1, 1);
}

// Play door close sound
if (audio_exists(snd_door_close)) {
    audio_play_sound(snd_door_close, 5, false);
}

// Update global door state
global.left_door_closed = true;

with (oG_Door_Closed2) {
action_change_object(oG_Door_Opening2, 1);
}
with (oG_Door_Closing2) {
action_change_object(oG_Door_Opening2, 1);
}

// Play door open sound
if (audio_exists(snd_door_open)) {
    audio_play_sound(snd_door_open, 5, false);
}

// Update global door state
global.right_door_closed = false;

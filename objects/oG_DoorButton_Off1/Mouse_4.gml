with (oG_Door_Open1) {
action_change_object(oG_Door_Closing1, 1);
}
with (oG_Door_Opening1) {
action_change_object(oG_Door_Closing1, 1);
}

// Update global door state
global.left_door_closed = true;

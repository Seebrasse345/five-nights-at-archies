with (oG_Door_Open2) {
action_change_object(oG_Door_Closing2, 1);
}
with (oG_Door_Opening2) {
action_change_object(oG_Door_Closing2, 1);
}

// Update global door state
global.right_door_closed = true;

/// @description Show only if Archie is at the door

if (global.archie_position == CAM.LEFT_DOOR) {
    sprite_index = sR_ArchieDoor;
    visible = true;
} else {
    visible = false;
}

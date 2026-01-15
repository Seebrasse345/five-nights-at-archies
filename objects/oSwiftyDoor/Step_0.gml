/// @description Show only if Swifty is at the right door

visible = (global.swifty_position == CAM.RIGHT_DOOR);

// Keep the door sprite sized to match the other door sprites
if (visible) {
    var target_w = sprite_get_width(sR_ArchieDoor);
    var target_h = sprite_get_height(sR_ArchieDoor);
    var spr_w = sprite_get_width(sprite_index);
    var spr_h = sprite_get_height(sprite_index);

    if (spr_w > 0 && spr_h > 0) {
        image_xscale = target_w / spr_w;
        image_yscale = target_h / spr_h;
    } else {
        image_xscale = 1;
        image_yscale = 1;
    }
}

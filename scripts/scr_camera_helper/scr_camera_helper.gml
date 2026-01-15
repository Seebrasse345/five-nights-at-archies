/// @description Camera Helper Functions

/// @function get_camera_sprite(camera_id)
/// @description Returns the correct sprite for a camera based on animatronic positions
/// @param {real} camera_id The camera to get the sprite for
/// @returns {asset.sprite} The sprite to display
function get_camera_sprite(camera_id) {
    // Check which animatronics are at this camera
    var archie_here = (global.archie_position == camera_id);
    var swifty_here = (global.swifty_position == camera_id);
    var greeny_here = (global.greeny_position == camera_id);

    switch (camera_id) {
        case CAM.CAM1_FRONT_DOOR:
            // Front Door - Archie only
            if (archie_here) {
                return sR_Front_Door_Archie;
            }
            return sR_Front_Door_No;

        case CAM.CAM2_BENJAMIN:
            // Benjamin Huntsman - Archie and/or Swifty
            if (archie_here && swifty_here) {
                return sR_BenjaminHuntsman_ArchieSwifty;
            } else if (archie_here) {
                return sR_BenjaminHuntsman_Archie;
            } else if (swifty_here) {
                return sR_BenjaminHuntsman_Swifty;
            }
            return sR_BenjaminHuntsman_No;

        case CAM.CAM3_DEMPSEYS:
            // Dempseys - Archie and/or Greeny
            if (archie_here && greeny_here) {
                return sR_Dempseys_ArchieGreeny;
            } else if (archie_here) {
                return sR_Dempseys_Archie;
            } else if (greeny_here) {
                return sR_Dempseys_Greeny;
            }
            return sR_Dempseys_No;

        case CAM.CAM4_STAIRCASE:
            // Staircase - Archie only
            if (archie_here) {
                return sR_Staircase_Archie;
            }
            return sR_Staircase_No;

        case CAM.CAM5_COWLI_ROAD:
            // Cowli Road - Swifty only
            if (swifty_here) {
                return sR_CowliRoad_Swifty;
            }
            return sR_CowliRoad_No;

        case CAM.CAM6_WESLEY_KITCHEN:
            // Wesley Kitchen - Swifty only
            if (swifty_here) {
                return sR_WesleyKitchen_Swifty;
            }
            return sR_WesleyKitchen_No;

        case CAM.CAM7_MATTHEW_DIM:
            // Matthew Dimension - Swifty only
            if (swifty_here) {
                return sR_MatthewDimension_Swifty;
            }
            return sR_MatthewDimension_No;

        case CAM.CAM8A_SWIFTY_VENT:
            // Swifty Vent - Swifty only (multiple stages)
            if (swifty_here) {
                // Random between the two swifty vent sprites
                return choose(sR_SwiftyVent_Swifty1, sR_SwiftyVent_Swifty2);
            }
            return sR_SwiftyVent_No;

        case CAM.CAM8B_BACKROOMS:
            // Backrooms - Greeny only
            if (greeny_here) {
                return sR_Backrooms_Greeny;
            }
            return sR_Backrooms_No;

        case CAM.CAM9_URZIKSTAN:
            // Urzikstan - Greeny only
            if (greeny_here) {
                return sR_Urzikstan_Greeny;
            }
            return sR_Urzikstan_No;

        case CAM.CAM10_LAUNDRY:
            // Laundry Room - no animatronics visit here
            return sR_LaundryRoom;
    }

    // Default fallback
    return sC_Blank_Screen;
}

/// @function switch_camera(camera_id)
/// @description Switches the camera view to the specified camera
/// @param {real} camera_id The camera to switch to
function switch_camera(camera_id) {
    global.current_camera = camera_id;

    // Reset swivel effect for new camera (starts from center)
    reset_camera_swivel();

    // Get the correct sprite based on animatronic positions
    var cam_sprite = get_camera_sprite(camera_id);

    // Update the camera screen
    with (oC_CamScreen) {
        sprite_index = cam_sprite;
        image_index = 0;
        image_speed = 1;
        // Reset position to base for new swivel cycle
        x = base_x;
        y = base_y;
    }

    // Reset static overlay position
    with (oC_CamStatic) {
        x = base_x;
        y = base_y;
    }

    // Play camera switch sound (static/click)
    if (audio_exists(snd_camera_switch)) {
        audio_play_sound(snd_camera_switch, 3, false);
    }

    // Create camera flash effect
    instance_create_depth(1280, 0, -1500, oC_CameraFlash);
}

/// @function update_current_camera()
/// @description Updates the current camera view (call when animatronics move)
function update_current_camera() {
    if (global.camera_up) {
        var cam_sprite = get_camera_sprite(global.current_camera);
        with (oC_CamScreen) {
            sprite_index = cam_sprite;
            image_index = 0;
            image_speed = 1;
        }
    }
}

/// @description Initialize Video Jumpscare

debug_log("oJumpscare Create - Video jumpscare");

var jumpscare_video = "jumpscare.mp4";
var keep_office_ambience = false;

if (global.jumpscare_animatronic == ANIMATRONIC.SWIFTY) {
    jumpscare_video = "swiftyjumpscare.mp4";
    keep_office_ambience = true;
} else if (global.jumpscare_animatronic == ANIMATRONIC.GREENY) {
    jumpscare_video = "Greenyjumpscare.mp4";
}

// Stop any other audio FIRST (video has its own audio)
if (!keep_office_ambience) {
    audio_stop_all();
} else {
    // Keep office ambience running alongside Swifty's jumpscare
    if (global.monitor_loop_sound != -1 && audio_is_playing(global.monitor_loop_sound)) {
        audio_stop_sound(global.monitor_loop_sound);
        global.monitor_loop_sound = -1;
    }
    start_office_ambience();
}

// Video state
video_playing = false;
video_finished = false;

// Store video surface reference
vid_surf = -1;
vid_w = 0;
vid_h = 0;

// Open the video
video_open(jumpscare_video);
debug_log("Video opened");

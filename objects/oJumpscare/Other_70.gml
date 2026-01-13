/// @description Async Social - Video Callbacks

var _type = async_load[? "type"];

if (_type == "video_start") {
    debug_log("VIDEO STARTED");
    video_playing = true;
}
else if (_type == "video_end") {
    if (!video_finished) {
        debug_log("VIDEO ENDED");
        video_finished = true;
        video_playing = false;
        global.game_state = GAME_STATE.GAME_OVER;
        video_close();
        alarm[0] = 60;
    }
}

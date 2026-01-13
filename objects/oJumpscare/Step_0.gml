/// @description Monitor video status

var status = video_get_status();

// Track when video starts playing
if (status == video_status_playing && !video_playing) {
    video_playing = true;
    debug_log("Video now playing");
}

// Fallback: check if video stopped/closed unexpectedly
if (video_playing && status == video_status_closed && !video_finished) {
    debug_log("Video closed unexpectedly - triggering end");
    video_finished = true;
    global.game_state = GAME_STATE.GAME_OVER;
    alarm[0] = 60;
}

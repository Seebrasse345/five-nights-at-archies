/// @description Cleanup

if (video_get_status() != 0) {
    video_close();
}

/// @description Initialize Video Jumpscare

debug_log("oJumpscare Create - Video jumpscare");

// Stop any other audio FIRST (video has its own audio)
audio_stop_all();

// Video state
video_playing = false;
video_finished = false;

// Store video surface reference
vid_surf = -1;
vid_w = 0;
vid_h = 0;

// Open the video
video_open("jumpscare.mp4");
debug_log("Video opened");

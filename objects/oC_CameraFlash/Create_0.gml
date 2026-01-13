/// @description Play camera switch sound

// Play the camera switch/static sound
if (audio_exists(snd_camera_switch)) {
    audio_play_sound(snd_camera_switch, 5, false);
}

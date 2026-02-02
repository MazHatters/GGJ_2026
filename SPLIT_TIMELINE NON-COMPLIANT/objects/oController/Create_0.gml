// Initialize global FPS cap (60 by default with vsync)
if (!variable_global_exists("fps_cap")) {
    global.fps_cap = 60;
    display_reset(0, true);
}

// Initialize pause and death systems
global.game_paused = false;
global.pause_showing_settings = false;
global.player_dead = false;

// MUSIC SQUAD: Primary Deployment
mus_cyber = audio_play_sound(muCyber, 100, true);
mus_fan   = audio_play_sound(muFantasy, 100, true);
mus_special = noone; // Handle for the special room music

audio_sound_gain(mus_cyber, 0, 0); 
audio_sound_gain(mus_fan, 0, 0);
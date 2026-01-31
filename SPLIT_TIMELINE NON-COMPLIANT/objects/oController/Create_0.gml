// Initialize global FPS cap (60 by default with vsync)
if (!variable_global_exists("fps_cap")) {
    global.fps_cap = 60;
    display_reset(0, true);
}

// Initialize pause system
global.game_paused = false;
global.pause_showing_settings = false;

// Initialize death state
global.player_dead = false;

// Inherit the parent event
event_inherited();

// Set FPS cap to 60 with vsync to prevent screen tearing
global.fps_cap = 60;
display_reset(0, true);

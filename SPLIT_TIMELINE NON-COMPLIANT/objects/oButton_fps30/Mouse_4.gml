// Inherit the parent event
event_inherited();

// Set FPS cap to 30 with vsync to prevent screen tearing
global.fps_cap = 30;
display_reset(0, true);

// Inherit the parent event
event_inherited();

// Uncapped - disable vsync
global.fps_cap = 0;
display_reset(0, false);

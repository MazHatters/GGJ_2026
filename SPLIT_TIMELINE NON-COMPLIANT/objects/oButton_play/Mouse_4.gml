// Inherit the parent event
event_inherited();

// --- OPERATION: DEPLOYMENT ---
// Kill the menu music
audio_stop_sound(muMain_menu);

// Move to the operational zone
room_goto(rTutorial_1);
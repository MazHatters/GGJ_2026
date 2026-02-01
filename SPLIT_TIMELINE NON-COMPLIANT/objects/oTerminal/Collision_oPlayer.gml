// Inherit the parent event
event_inherited();

// Report to the Commanding Officer (The Door)
if (keyboard_check_pressed(ord("E")))
{
	if (instance_exists(oDoor))
		oDoor.receive_signal(terminal_id);
}
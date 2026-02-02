// --- ONE-WAY OVERRIDE PROTOCOL ---
if (room == rAnwar) // <--- INSERT TARGET ROOM NAME
{
    // 1. TERMINATE STANDARD FREQUENCIES
    audio_stop_sound(mus_cyber);
    audio_stop_sound(mus_fan);
    
    // 2. DISARM HANDLES (Prevents Step Event from trying to fade dead sounds)
    mus_cyber = noone;
    mus_fan   = noone;
    
    // 3. DEPLOY SPECIAL UNIT
    if (!audio_is_playing(mus_special)) // <- ADD ANWAR MUSIC HERE
	{
        mus_special = audio_play_sound(muAnwar, 100, true); // <- ADD ANWAR MUSIC HERE
    }
}
// oMenu_Manager - Create Event

// 1. RECONNAISSANCE: Is the menu music already active?
if (!audio_is_playing(muMain_menu)) 
{
    // 2. CLEAN SLATE: Only wipe the board if the music WASN'T playing.
    // This implies we came from the Game Level or a fresh boot.
    audio_stop_all(); 

    // 3. EXECUTION: Start the music
    audio_play_sound(muMain_menu, 100, true);
}
// SIR! If the music IS playing (coming back from Settings), 
// we do absolutely nothing. The track continues uninterrupted!
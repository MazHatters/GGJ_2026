// ESC key - Toggle pause (only in gameplay room)
if (keyboard_check_pressed(vk_escape) && room != rPause_menu && room != rMain_menu) {
    // If showing settings in pause menu, go back to pause menu
    if (global.pause_showing_settings) {
        global.pause_showing_settings = false;
    } else {
        global.game_paused = !global.game_paused;
    }
}

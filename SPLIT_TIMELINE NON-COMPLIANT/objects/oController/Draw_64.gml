// Draw pause menu overlay when paused
if (global.game_paused && room == rPlaystage) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();
    var _center_x = _gui_w / 2;
    
    // Draw semi-transparent black overlay
    draw_set_color(c_black);
    draw_set_alpha(0.7);
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    draw_set_alpha(1);
    
    // Get mouse position in GUI coordinates
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _clicked = mouse_check_button_pressed(mb_left);
    
    // Check if showing settings overlay
    if (global.pause_showing_settings) {
        // Draw "SETTINGS" title
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text(_center_x, 150, "SETTINGS");
        
        // Draw "FPS CAP" text
        draw_text(_center_x, 250, "FPS CAP");
        
        // FPS buttons
        var _button_w = 160;
        var _button_h = 48;
        var _fps_buttons = [
            {x: _center_x - 250, y: 350, text: "30", fps: 30},
            {x: _center_x, y: 350, text: "60", fps: 60},
            {x: _center_x + 250, y: 350, text: "Uncapped", fps: 0}
        ];
        
        // Draw FPS buttons
        for (var i = 0; i < array_length(_fps_buttons); i++) {
            var _btn = _fps_buttons[i];
            var _bx = _btn.x - _button_w / 2;
            var _by = _btn.y - _button_h / 2;
            var _hovering = point_in_rectangle(_mx, _my, _bx, _by, _bx + _button_w, _by + _button_h);
            var _is_active = (_btn.fps == global.fps_cap);
            
            // Draw button (inverted if active)
            if (_is_active) {
                draw_set_color(c_white);
                draw_rectangle(_bx, _by, _bx + _button_w, _by + _button_h, false);
                draw_set_color(c_black);
            } else {
                draw_set_color(_hovering ? c_ltgray : c_gray);
                draw_rectangle(_bx, _by, _bx + _button_w, _by + _button_h, false);
                draw_set_color(c_white);
            }
            
            draw_rectangle(_bx, _by, _bx + _button_w, _by + _button_h, true);
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_text(_btn.x, _btn.y, _btn.text);
            
            // Handle click
            if (_hovering && _clicked) {
                global.fps_cap = _btn.fps;
                if (_btn.fps == 0) {
                    display_reset(0, false);  // Disable vsync for uncapped
                } else {
                    game_set_speed(_btn.fps, gamespeed_fps);
                    display_reset(0, true);  // Enable vsync
                }
            }
        }
        
        // Back button
        var _back_y = 550;
        var _back_bx = _center_x - _button_w / 2;
        var _back_by = _back_y - _button_h / 2;
        var _back_hovering = point_in_rectangle(_mx, _my, _back_bx, _back_by, _back_bx + _button_w, _back_by + _button_h);
        
        draw_set_color(_back_hovering ? c_ltgray : c_gray);
        draw_rectangle(_back_bx, _back_by, _back_bx + _button_w, _back_by + _button_h, false);
        draw_set_color(c_white);
        draw_rectangle(_back_bx, _back_by, _back_bx + _button_w, _back_by + _button_h, true);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text(_center_x, _back_y, "Back");
        
        if (_back_hovering && _clicked) {
            global.pause_showing_settings = false;
        }
    } else {
        // Draw "PAUSED" text
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text(_center_x, 150, "PAUSED");
        
        // Define button properties
        var _button_w = 256;
        var _button_h = 48;
        var _buttons = [
            {y: 250, text: "Resume", action: 0},
            {y: 350, text: "Restart", action: 1},
            {y: 450, text: "Settings", action: 2},
            {y: 550, text: "Quit", action: 3}
        ];
        
        // Draw each button
        for (var i = 0; i < array_length(_buttons); i++) {
            var _button = _buttons[i];
            var _bx = _center_x - _button_w / 2;
            var _by = _button.y - _button_h / 2;
            
            // Check if mouse is hovering
            var _hovering = point_in_rectangle(_mx, _my, _bx, _by, _bx + _button_w, _by + _button_h);
            
            // Draw button background
            draw_set_color(_hovering ? c_ltgray : c_gray);
            draw_rectangle(_bx, _by, _bx + _button_w, _by + _button_h, false);
            
            // Draw button border
            draw_set_color(c_white);
            draw_rectangle(_bx, _by, _bx + _button_w, _by + _button_h, true);
            
            // Draw button text
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_set_color(c_white);
            draw_text(_center_x, _button.y, _button.text);
            
            // Handle click
            if (_hovering && _clicked) {
                switch (_button.action) {
                    case 0:  // Resume
                        global.game_paused = false;
                        break;
                    case 1:  // Restart
                        room_restart();
                        global.game_paused = false;
                        break;
                    case 2:  // Settings
                        global.pause_showing_settings = true;
                        break;
                    case 3:  // Quit
                        room_goto(rMain_menu);
                        global.game_paused = false;
                        break;
                }
            }
        }
    }
}

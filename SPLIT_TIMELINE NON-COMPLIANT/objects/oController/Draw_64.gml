// Draw pause menu overlay when paused
if (global.game_paused && room != rMain_menu && room != rPause_menu) {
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
    
    // Button scale factors (based on sprite size)
    var _sprite_w = sprite_get_width(sButton_normal);
    var _sprite_h = sprite_get_height(sButton_normal);
    
    // Check if showing settings overlay
    if (global.pause_showing_settings) {
        // Draw "SETTINGS" title
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text(_center_x, 150, "SETTINGS");
        
        // Draw "FPS CAP" text
        draw_text(_center_x, 250, "FPS CAP");
        
        // FPS buttons - smaller scale for these
        var _fps_scale_x = 5;
        var _fps_scale_y = 1.5;
        var _fps_button_w = _sprite_w * _fps_scale_x;
        var _fps_button_h = _sprite_h * _fps_scale_y;
        
        var _fps_buttons = [
            {x: _center_x - 280, y: 350, text: "30", fps: 30},
            {x: _center_x, y: 350, text: "60", fps: 60},
            {x: _center_x + 280, y: 350, text: "Uncapped", fps: 0}
        ];
        
        // Draw FPS buttons using sprites
        for (var i = 0; i < array_length(_fps_buttons); i++) {
            var _btn = _fps_buttons[i];
            var _bx = _btn.x - _fps_button_w / 2;
            var _by = _btn.y - _fps_button_h / 2;
            var _hovering = point_in_rectangle(_mx, _my, _bx, _by, _bx + _fps_button_w, _by + _fps_button_h);
            var _is_active = (_btn.fps == global.fps_cap);
            
            // Choose sprite and tint
            var _spr = _hovering ? sButton_hover : sButton_normal;
            var _tint = _is_active ? c_lime : c_white;
            
            draw_sprite_ext(_spr, 0, _btn.x, _btn.y, _fps_scale_x, _fps_scale_y, 0, _tint, 1);
            
            // Draw text
            draw_set_color(c_white);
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
        var _back_button_w = _sprite_w * _fps_scale_x;
        var _back_button_h = _sprite_h * _fps_scale_y;
        var _back_bx = _center_x - _back_button_w / 2;
        var _back_by = _back_y - _back_button_h / 2;
        var _back_hovering = point_in_rectangle(_mx, _my, _back_bx, _back_by, _back_bx + _back_button_w, _back_by + _back_button_h);
        
        var _back_spr = _back_hovering ? sButton_hover : sButton_normal;
        draw_sprite_ext(_back_spr, 0, _center_x, _back_y, _fps_scale_x, _fps_scale_y, 0, c_white, 1);
        
        draw_set_color(c_white);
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
        
        // Button scale
        var _scale_x = 8;
        var _scale_y = 1.5;
        var _button_w = _sprite_w * _scale_x;
        var _button_h = _sprite_h * _scale_y;
        
        var _buttons = [
            {y: 250, text: "Resume", action: 0},
            {y: 350, text: "Restart", action: 1},
            {y: 450, text: "Settings", action: 2},
            {y: 550, text: "Quit", action: 3}
        ];
        
        // Draw each button using sprites
        for (var i = 0; i < array_length(_buttons); i++) {
            var _button = _buttons[i];
            var _bx = _center_x - _button_w / 2;
            var _by = _button.y - _button_h / 2;
            
            // Check if mouse is hovering
            var _hovering = point_in_rectangle(_mx, _my, _bx, _by, _bx + _button_w, _by + _button_h);
            
            // Draw button sprite
            var _spr = _hovering ? sButton_hover : sButton_normal;
            draw_sprite_ext(_spr, 0, _center_x, _button.y, _scale_x, _scale_y, 0, c_white, 1);
            
            // Draw button text
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_set_color(c_black); // <- TESTING COLOURS
            draw_text(_center_x, _button.y, _button.text);
            
            // Handle click
            if (_hovering && _clicked) {
                switch (_button.action) {
                    case 0:  // Resume
                        global.game_paused = false;
                        break;
                    case 1:  // Restart
                        // Reset player to spawn position for this room
                        if (instance_exists(oPlayer)) {
                            var _room_key = string(room);
                            if (variable_instance_exists(oPlayer, "spawn_positions") && ds_map_exists(oPlayer.spawn_positions, _room_key)) {
                                var _spawn = oPlayer.spawn_positions[? _room_key];
                                oPlayer.x = _spawn.spawn_x;
                                oPlayer.y = _spawn.spawn_y;
								oPlayer.mask_on = false;
                                oPlayer.movex = 0;
                                oPlayer.movey = 0;
                            }
                        }
                        global.game_paused = false;
                        break;
                    case 2:  // Settings
                        global.pause_showing_settings = true;
                        break;
                    case 3:  // Quit
                        // Destroy persistent player before going to main menu
                        if (instance_exists(oPlayer)) {
                            instance_destroy(oPlayer);
                        }
                        global.game_paused = false;
                        room_goto(rMain_menu);
                        break;
                }
            }
        }
    }
}

// Draw death screen overlay when player is dead
if (global.player_dead && room != rMain_menu) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();
    var _center_x = _gui_w / 2;
    
    // Draw grey/desaturated overlay to create death effect
    draw_set_color(c_gray);
    draw_set_alpha(0.8);
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    draw_set_alpha(1);
    
    // Get mouse position in GUI coordinates
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _clicked = mouse_check_button_pressed(mb_left);
    
    // Draw "Timelines corrupted" text
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text_transformed(_center_x, 250, "Timelines corrupted", 2, 2, 0);
    
    // Button scale factors (based on sprite size)
    var _sprite_w = sprite_get_width(sButton_normal);
    var _sprite_h = sprite_get_height(sButton_normal);
    var _scale_x = 8;
    var _scale_y = 1.5;
    var _button_w = _sprite_w * _scale_x;
    var _button_h = _sprite_h * _scale_y;
    
    // Death screen buttons
    var _death_buttons = [
        {y: 400, text: "Restart", action: 0},
        {y: 500, text: "Main Menu", action: 1}
    ];
    
    // Draw each button using sprites
    for (var i = 0; i < array_length(_death_buttons); i++) {
        var _button = _death_buttons[i];
        var _bx = _center_x - _button_w / 2;
        var _by = _button.y - _button_h / 2;
        
        // Check if mouse is hovering
        var _hovering = point_in_rectangle(_mx, _my, _bx, _by, _bx + _button_w, _by + _button_h);
        
        // Draw button sprite
        var _spr = _hovering ? sButton_hover : sButton_normal;
        draw_sprite_ext(_spr, 0, _center_x, _button.y, _scale_x, _scale_y, 0, c_white, 1);
        
        // Draw button text
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_white);
        draw_text(_center_x, _button.y, _button.text);
        
        // Handle click
        if (_hovering && _clicked) {
            switch (_button.action) {
                case 0:  // Restart
                    // Reset player to spawn position for this room
                    if (instance_exists(oPlayer)) {
                        var _room_key = string(room);
                        if (variable_instance_exists(oPlayer, "spawn_positions") && ds_map_exists(oPlayer.spawn_positions, _room_key)) {
                            var _spawn = oPlayer.spawn_positions[? _room_key];
                            oPlayer.x = _spawn.spawn_x;
                            oPlayer.y = _spawn.spawn_y;
                            oPlayer.movex = 0;
                            oPlayer.movey = 0;
                        }
                    }
                    global.player_dead = false;
                    break;
                case 1:  // Main Menu
                    // Destroy persistent player before going to main menu
                    if (instance_exists(oPlayer)) {
                        instance_destroy(oPlayer);
                    }
                    global.player_dead = false;
                    room_goto(rMain_menu);
                    break;
            }
        }
    }
}

// Handle parallax for both worlds


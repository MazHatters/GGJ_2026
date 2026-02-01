// 1. SENSOR ARRAY: Check for mouse presence
var _hovering = position_meeting(mouse_x, mouse_y, id);

// 2. AUDIO TRIGGER: Play sound ONLY on the frame the mouse enters
if (_hovering && !was_hovering) {
    audio_play_sound(soButton_hover, 1, false); 
}
// Update memory for the next frame
was_hovering = _hovering; 

// 3. VISUAL STATE: Handle sprite swapping
var _target_sprite = _hovering ? sButton_hover : sButton_normal;
if (sprite_index != _target_sprite) {
    sprite_index = _target_sprite;
}

// 4. INTELLIGENCE CHECK: Is this the active configuration?
var _is_active = false;
if (variable_instance_exists(id, "fps_cap") && variable_global_exists("fps_cap")) {
    if (fps_cap == global.fps_cap) {
        _is_active = true;
    }
}

// 5. RENDERING: Draw the physical button
if (_is_active) {
    // Active state uses tactical highlight (c_lime)
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_lime, image_alpha);
} else {
    draw_self();
}

// 6. COMMUNICATION: Draw the button label
draw_set_valign(fa_center);
draw_set_halign(fa_middle);
draw_set_colour(c_black);
draw_text(x, y, text);
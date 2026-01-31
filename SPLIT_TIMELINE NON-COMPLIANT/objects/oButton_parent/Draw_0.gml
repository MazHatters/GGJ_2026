// Handle hover sprite change (only change when needed to avoid frame drops)
var _hovering = position_meeting(mouse_x, mouse_y, id);
var _target_sprite = _hovering ? sButton_hover : sButton_normal;
if (sprite_index != _target_sprite) {
    sprite_index = _target_sprite;
}

// Check if this is an FPS button and if it's the active one
var _is_active = false;
if (variable_instance_exists(id, "fps_cap") && variable_global_exists("fps_cap")) {
    // 0 means uncapped
    if (fps_cap == global.fps_cap) {
        _is_active = true;
    }
}

// Draw sprite with highlight tint if active (instead of blend mode subtract)
if (_is_active) {
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_lime, image_alpha);
} else {
    draw_self();
}

draw_set_valign(fa_center);
draw_set_halign(fa_middle);

// Text color
draw_set_colour(c_black);
draw_text(x, y, text);
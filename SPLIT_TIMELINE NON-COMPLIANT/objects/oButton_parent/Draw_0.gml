// Check if this is an FPS button and if it's the active one
var _is_active = false;
if (variable_instance_exists(id, "fps_cap") && variable_global_exists("fps_cap")) {
    // 0 means uncapped
    if (fps_cap == global.fps_cap) {
        _is_active = true;
    }
}

// Draw sprite with color inversion if active
if (_is_active) {
    gpu_set_blendmode(bm_subtract);
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    gpu_set_blendmode(bm_normal);
} else {
    draw_self();
}

draw_set_valign(fa_center);
draw_set_halign(fa_middle);

// Invert text color if active
if (_is_active) {
    draw_set_colour(c_black);
} else {
    draw_set_colour(c_white);
}
draw_text(x, y, text);
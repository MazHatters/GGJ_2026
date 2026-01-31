// Draw mask icon in top left corner
var _icon_x = 50;
var _icon_y = 50;
var _icon_scale = 0.5; // Scale down from 128x128 to 64x64

// Check if on cooldown and draw appropriate sprite
if (mask_cooldown > 0) {
    draw_sprite_ext(sMask_cd, 0, _icon_x, _icon_y, _icon_scale, _icon_scale, 0, c_white, 1);
} else {
    draw_sprite_ext(sMask_ready, 0, _icon_x, _icon_y, _icon_scale, _icon_scale, 0, c_white, 1);
}

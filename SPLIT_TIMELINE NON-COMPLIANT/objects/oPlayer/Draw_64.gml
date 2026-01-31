// Draw mask icon in top left corner (temporary colored box)
var _icon_x = 20;
var _icon_y = 20;
var _icon_size = 32;

// Check if on cooldown
var _on_cooldown = (mask_cooldown > 0);

if (_on_cooldown) {
    // Grey out when on cooldown
    draw_set_color(c_gray);
    draw_set_alpha(0.5);
} else {
    // Draw normal colored icon based on world
    var _color = mask_on ? make_color_rgb(255, 105, 180) : make_color_rgb(0, 255, 255); // Pink : Cyan
    draw_set_color(_color);
    draw_set_alpha(1);
}

// Draw filled rectangle
draw_rectangle(_icon_x, _icon_y, _icon_x + _icon_size, _icon_y + _icon_size, false);

// Reset alpha
draw_set_alpha(1);

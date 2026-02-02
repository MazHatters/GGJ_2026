var cyber_front = layer_get_id("Cyber_front");
var cyber_back = layer_get_id("Cyber_back");
var fan_1 = layer_get_id("Fan_1");
var fan_2 = layer_get_id("Fan_2");
var fan_3 = layer_get_id("Fan_3");
var fan_4 = layer_get_id("Fan_4");
var hint = layer_get_id("Hint");

var _fade_time = 500;

if (!instance_exists(oPlayer)) exit;

if (oPlayer.mask_on == true)
{
    // --- GUARDED AUDIO TRANSITION ---
    // Only execute if standard tracks are commissioned
    if (mus_fan != noone && mus_cyber != noone) {
        audio_sound_gain(mus_fan, 1, _fade_time);   
        audio_sound_gain(mus_cyber, 0, _fade_time); 
    }

    // --- VISUALS ---
    layer_set_visible(fan_1, true);
    layer_set_visible(fan_2, true);
    layer_set_visible(fan_3, true);
    layer_set_visible(fan_4, true);
    layer_set_visible(cyber_front, false);
    layer_set_visible(cyber_back, false);
    
    if (room == rPuzzle) layer_set_visible(hint, true);

    // Parallax logic...
    layer_x(fan_1, lerp(0, camera_get_view_x(view_camera[0]), 0.2));
    layer_x(fan_2, lerp(0, camera_get_view_x(view_camera[0]), 0.4));
    layer_x(fan_3, lerp(0, camera_get_view_x(view_camera[0]), 0.6));
    layer_x(fan_4, lerp(0, camera_get_view_x(view_camera[0]), 0.8));
    
    if (room == rDrop) {
        layer_y(fan_1, lerp(0, camera_get_view_y(view_camera[0]), 0.2));
        layer_y(fan_2, lerp(0, camera_get_view_y(view_camera[0]), 0.4));
        layer_y(fan_3, lerp(0, camera_get_view_y(view_camera[0]), 0.6));
        layer_y(fan_4, lerp(0, camera_get_view_y(view_camera[0]), 0.8));
    }
}
else if (oPlayer.mask_on == false)
{
    // --- GUARDED AUDIO TRANSITION ---
    if (mus_fan != noone && mus_cyber != noone) {
        audio_sound_gain(mus_fan, 0, _fade_time);   
        audio_sound_gain(mus_cyber, 1, _fade_time); 
    }

    // --- VISUALS ---
    layer_set_visible(cyber_front, true);
    layer_set_visible(cyber_back, true);
    layer_set_visible(fan_1, false);
    layer_set_visible(fan_2, false);
    layer_set_visible(fan_3, false);
    layer_set_visible(fan_4, false);
    
    if (room == rPuzzle) layer_set_visible(hint, false);
    
    layer_x(cyber_front, lerp(0, camera_get_view_x(view_camera[0]), 0.4));
    layer_x(cyber_back,  lerp(0, camera_get_view_x(view_camera[0]), 0.8));
    
    if (room == rDrop) {
        layer_y(cyber_front, lerp(0, camera_get_view_y(view_camera[0]), 0.4));
        layer_y(cyber_back,  lerp(0, camera_get_view_y(view_camera[0]), 0.8));
    }
}
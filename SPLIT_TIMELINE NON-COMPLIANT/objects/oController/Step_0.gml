var cyber_front = layer_get_id("Cyber_front");
var cyber_back = layer_get_id("Cyber_back");

layer_x(cyber_front, lerp(0, camera_get_view_x(view_camera[0]), 0.4));
layer_x(cyber_back,  lerp(0, camera_get_view_x(view_camera[0]), 0.8));
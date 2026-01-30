if !instance_exists(oPlayer) exit;

//Get cam width/height, also get desired camera position
camW = camera_get_view_width(view_camera[0]) * 0.5;
camH = camera_get_view_height(view_camera[0]) * 0.5;

//Camera starting position
xTo = oPlayer.x;
yTo = oPlayer.y;

//Smoothing out camera movement
x += ((xTo - x)/25);
y += ((yTo - y)/25);

//Keeping camera in the room and ensuring the camera doesn't go out of bounds
x = clamp(x, camW, room_width - camW);
y = clamp(y, camH, room_height - camH);

//Update cam position
camera_set_view_pos(view_camera[0], x- camW, y - camH);
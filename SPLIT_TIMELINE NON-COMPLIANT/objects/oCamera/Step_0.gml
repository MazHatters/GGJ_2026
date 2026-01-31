if !instance_exists(oPlayer) exit;

// 1. INTEL: Capture the player's current momentum
var _player_spd = point_distance(0, 0, oPlayer.movex, oPlayer.movey);

// 2. LOGIC: Calculate a Dynamic Divisor
// We want the divisor to drop from 25 (slow) down to 5 (fast/aggressive)
// Adjust the '0.5' multiplier to control how quickly it scales
var _min_divisor = 5;
var _max_divisor = 25;
var _dynamic_divisor = max(_min_divisor, _max_divisor - (_player_spd * 1.5));

// Get cam width/height
camW = camera_get_view_width(view_camera[0]) * 0.5;
camH = camera_get_view_height(view_camera[0]) * 0.5;

// Camera target position
xTo = oPlayer.x;
yTo = oPlayer.y;

// 3. EXECUTION: Apply movement using the Dynamic Divisor
x += ((xTo - x) / _dynamic_divisor);
y += ((yTo - y) / _dynamic_divisor);

// Keeping camera in bounds
x = clamp(x, camW, room_width - camW);
y = clamp(y, camH, room_height - camH);

// Update cam position
camera_set_view_pos(view_camera[0], x - camW, y - camH);
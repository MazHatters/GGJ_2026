var left = keyboard_check(ord("A")) || keyboard_check(vk_left);
var right = keyboard_check(ord("D")) || keyboard_check(vk_right);
var jump = keyboard_check(ord("W")) || keyboard_check(vk_up);
var interact = keyboard_check(ord("E"));
var mask_switch = keyboard_check_pressed(vk_space);


movey += grav;
movex = (right - left) * movespd;

if (place_meeting(x,y + 1, oTest_platforms) && jump)
	movey = -20;
if (!mask_on && place_meeting(x,y + 1, oTest_a) && jump)
	movey = -20;
if (mask_on && place_meeting(x,y + 1, oTest_b) && jump)
	movey = -20;

if (mask_switch)
{
	if (mask_on == false)
		mask_on = true;
	else
		mask_on = false;
}

// PURE PROXIMITY EXTRACTION - NO BIAS, NO MERCY
var _stuck_inst = noone;
if (!mask_on && place_meeting(x, y, oTest_a)) _stuck_inst = instance_place(x, y, oTest_a);
if (mask_on && place_meeting(x, y, oTest_b)) _stuck_inst = instance_place(x, y, oTest_b);

if (_stuck_inst != noone) {
    var _push_spd = 12;

    // We calculate the distance required for the PLAYER'S EDGES to clear the BLOCK'S EDGES
    // Player is 64x64, origin is center (32px offset)
    var _dist_to_left   = abs((x + 32) - _stuck_inst.bbox_left);
    var _dist_to_right  = abs((x - 32) - _stuck_inst.bbox_right);
    var _dist_to_top    = abs((y + 32) - _stuck_inst.bbox_top);
    var _dist_to_bottom = abs((y - 32) - _stuck_inst.bbox_bottom);

    // Find the absolute shortest path to freedom
    var _min_d = min(_dist_to_left, _dist_to_right, _dist_to_top, _dist_to_bottom);

    // Execute the nudge toward the closest exit
    if (_min_d == _dist_to_left)       x -= _push_spd;
    else if (_min_d == _dist_to_right) x += _push_spd;
    else if (_min_d == _dist_to_top)    y -= _push_spd;
    else if (_min_d == _dist_to_bottom) y += _push_spd;

    // Neutralize standard movement to prevent logic conflicts
    movex = 0;
    movey = 0;
}

// HORIZONTAL MOVEMENT
for (var i = 0; i < abs(movex); i++)
{
    var _target_x = x + sign(movex);
    var _collision = false;

    // 1. Check Permanent Platforms
    if (place_meeting(_target_x, y, oTest_platforms))
        _collision = true;
		
	
    if (place_meeting(_target_x, y, oDoor))
        _collision = true;

    // 2. Check Mask B (Only when mask is ON)
    if (mask_on && place_meeting(_target_x, y, oTest_b))
        _collision = true;

    // 3. Check Mask A (Only when mask is OFF)
    if (!mask_on && place_meeting(_target_x, y, oTest_a))
        _collision = true;

    // FINAL EXECUTION: Only move if the path is clear
    if (!_collision)
        x += sign(movex);
   else
   {
        movex = 0; // Halt momentum
        break;     // Exit the loop; the wall isn't moving, Sir!
   }
}

// VERTICAL MOVEMENT
for (var i = 0; i < abs(movey); i++)
{
    var _target_y = y + sign(movey);
    var _collision = false;

    if (place_meeting(x, _target_y, oTest_platforms))
        _collision = true;
		
    if (place_meeting(x, _target_y, oDoor))
        _collision = true;

    if (mask_on && place_meeting(x, _target_y, oTest_b))
        _collision = true;

    if (!mask_on && place_meeting(x, _target_y, oTest_a))
        _collision = true;

    if (!_collision)
        y += sign(movey);
    else
	{
        movey = 0;
        break;
	}
}

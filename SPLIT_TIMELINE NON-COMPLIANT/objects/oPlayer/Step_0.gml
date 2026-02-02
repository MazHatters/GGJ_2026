// --- SECTION 1: GLOBAL OVERRIDE ---
if (global.game_paused) exit;

if (global.player_dead) {
    visible = false;
    exit;
} else {
    visible = true;
}

// --- SECTION 2: SENSOR ARRAY ---
var left         = keyboard_check(ord("A")) || keyboard_check(vk_left);
var right        = keyboard_check(ord("D")) || keyboard_check(vk_right);
var jump         = keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up); // PRESS check for precision
var down         = keyboard_check(ord("S")) || keyboard_check(vk_down);
var interact     = keyboard_check(ord("E"));
var mask_switch  = keyboard_check_pressed(vk_space);

// THE COYOTE SENSOR: Check if physically touching any valid terrain
var _physically_grounded = place_meeting(x, y + 1, oGlobal_platforms) 
                         || place_meeting(x, y + 1, oDoor)
                         || (!mask_on && place_meeting(x, y + 1, oTest_a))
                         || (mask_on && place_meeting(x, y + 1, oTest_b));

// UPDATE COYOTE TIMER
if (_physically_grounded) {
    coyote_time_timer = coyote_time_max; // Reset the grace window
} else {
    coyote_time_timer--; // Deplete the window
}

// --- SECTION 3: MOMENTUM & PHYSICS ---
// Gravity and fast fall
if (down && !_physically_grounded) {
    movey += grav + fast_fall_speed;
} else {
    movey += grav;
}

// Horizontal Movement Logic
if (_physically_grounded) {
    // ON GROUND: Direct Control
    movex = (right - left) * movespd;
} else {
    // IN AIR: Momentum-Based Control
    var _input = (right - left);
    if (_input != 0) {
        movex += _input * (movespd * 0.3);
        movex = clamp(movex, -movespd, movespd);
    } else {
        movex *= (1 - air_friction);
        if (abs(movex) < 0.1) movex = 0;
    }
}

// JUMP EXECUTION: Utilizing Coyote Window
if (jump && coyote_time_timer > 0) {
    movey = -30;
    coyote_time_timer = 0; // Exhaust timer to prevent double-jumps

	// --- AUDIO SIGNAL: JUMP ---
	// Priority set to 10 to ensure it overrides background noise
	audio_play_sound(soJump, 10, false, 1, 0, random_range(0.8, 1.2));
}

// --- SECTION 4: MASK UTILITY ---
if (mask_cooldown > 0) {
    mask_cooldown -= 1 / room_speed;
    if (mask_cooldown < 0) mask_cooldown = 0;
}

if (mask_switch && mask_cooldown <= 0) {
    mask_on = !mask_on;
    mask_cooldown = mask_cooldown_time;
}

// --- SECTION 5: EXTRACTION & COLLISION ---
// INSTANT SNAP EXTRACTION - Finds valid space, avoids global platforms
var _stuck_inst = noone;
if (!mask_on && place_meeting(x, y, oTest_a)) _stuck_inst = instance_place(x, y, oTest_a);
if (mask_on && place_meeting(x, y, oTest_b)) _stuck_inst = instance_place(x, y, oTest_b);

if (_stuck_inst != noone) {
    // Player is 64x64, origin is center (32px offset)
    var _half = 64;
    var _padding = 1; // Small buffer to ensure we're fully outside
    
    // Calculate snap positions for each direction (where player CENTER needs to be)
    var _snap_left   = _stuck_inst.bbox_left - _half - _padding;
    var _snap_right  = _stuck_inst.bbox_right + _half + _padding;
    var _snap_top    = _stuck_inst.bbox_top - _half - _padding;
    var _snap_bottom = _stuck_inst.bbox_bottom + _half + _padding;
    
    // Calculate distances to each snap position
    var _dist_left   = abs(x - _snap_left);
    var _dist_right  = abs(x - _snap_right);
    var _dist_top    = abs(y - _snap_top);
    var _dist_bottom = abs(y - _snap_bottom);
    
    // Build array of [distance, direction, snap_x, snap_y] sorted by distance
    var _options = [
        [_dist_left,   0, _snap_left,  y],
        [_dist_right,  1, _snap_right, y],
        [_dist_top,    2, x, _snap_top],
        [_dist_bottom, 3, x, _snap_bottom]
    ];
    
    // Sort by distance (bubble sort for 4 elements)
    for (var i = 0; i < 3; i++) {
        for (var j = 0; j < 3 - i; j++) {
            if (_options[j][0] > _options[j+1][0]) {
                var _temp = _options[j];
                _options[j] = _options[j+1];
                _options[j+1] = _temp;
            }
        }
    }
    
    // Try each option in order of distance, pick first valid one
    var _snapped = false;
    for (var i = 0; i < 4 && !_snapped; i++) {
        var _try_x = _options[i][2];
        var _try_y = _options[i][3];
        
        // Check if this position collides with global platforms or doors
        var _blocked = place_meeting(_try_x, _try_y, oGlobal_platforms) 
                    || place_meeting(_try_x, _try_y, oDoor);
        
        // Also check if we'd still be inside any world-specific block
        if (!_blocked && !mask_on && place_meeting(_try_x, _try_y, oTest_a)) _blocked = true;
        if (!_blocked && mask_on && place_meeting(_try_x, _try_y, oTest_b)) _blocked = true;
        
        if (!_blocked) {
            // Valid position found - INSTANT SNAP
            x = _try_x;
            y = _try_y;
            _snapped = true;
        }
    }
    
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
    if (place_meeting(_target_x, y, oGlobal_platforms))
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

    if (place_meeting(x, _target_y, oGlobal_platforms))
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

// Handle animations
// --- ORIENTATION & ANIMATION ---
var _dir = right - left;

// 1. DIRECTIONAL LOCK: Only update scale when there is active input
if (_dir != 0) 
    image_xscale = _dir;


// 2. STATE DETERMINATION: Grounded vs. Airborne
if (_physically_grounded) {
    if (_dir != 0) {
        // MOVING ON GROUND
        sprite_index = sPlayer_run;
        image_speed = 1;
    } else {
        // STATIONARY ON GROUND
        sprite_index = sPlayer_idle;
        image_speed = 1;
    }
}
else 
{
    // AIRBORNE OPERATIONS
    image_speed = 1; // Animation is active
    
    if (movey < 0) 
    {
        // ASCENDING: Upward momentum detected
        sprite_index = sPlayer_jump;
    } 
    else 
    {
        // DESCENDING: Gravity has reclaimed the player
        sprite_index = sPlayer_fall;
    }
}
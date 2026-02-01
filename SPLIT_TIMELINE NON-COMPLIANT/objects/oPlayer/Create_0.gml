movex = 0;
movey = 0;

// FORCE TOP DEPTH
depth = -9999;

movespd = 15;
grav = 1.2;
fast_fall_speed = 2.5; // Extra downward acceleration when holding S
air_friction = 0.15; // Momentum decay in air (lower = more slide)
hurt = false;
mask_on = false;

// Mask cooldown system
mask_cooldown = 0;
mask_cooldown_time = 0.5; // 0.5 seconds cooldown

// Coyote timing
coyote_time_max = 15; // Frames of grace (6 frames = 0.1s at 60fps)
coyote_time_timer = 0;

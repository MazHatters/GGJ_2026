// Room Start event - store spawn position for this room
// This allows restart to reset player position properly

// Initialize spawn positions map if it doesn't exist
if (!variable_instance_exists(id, "spawn_positions")) {
    spawn_positions = ds_map_create();
}

// Store current position as spawn point for this room (only first time entering)
var _room_key = string(room);
if (!ds_map_exists(spawn_positions, _room_key)) {
    ds_map_add(spawn_positions, _room_key, {spawn_x: x, spawn_y: y});
}

// Reset velocity on room start
movex = 0;
movey = 0;

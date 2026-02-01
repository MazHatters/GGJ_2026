// Tracking progress
current_index = 0;

// The Validation Function
receive_signal = function(_val) {
    // Check if the input matches the current required step
    if (_val == sequence_goal[current_index]) {
        current_index++; // Move to next step in sequence
        
        // Check for total victory
        if (current_index >= array_length(sequence_goal)) {
            instance_destroy(); // MISSION ACCOMPLISHED
        }
    } else {
        // FAIL: Reset the formation!
        current_index = 0;
        // Optional: Add a "failure" sound or screen shake here, Sir!
    }
}
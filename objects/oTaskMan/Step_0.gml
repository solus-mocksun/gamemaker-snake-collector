// Only generate calls when on map
if(room != rmMap) {
    exit;
}

// Call timer
if(!hasActiveCall) {
    callTimer++;
	
	 // Don't spawn new calls if already have 3+ active tasks
    if(ds_list_size(activeMarkers) >= 5) {
        callTimer = 0;
        exit;
    }
    
    if(callTimer >= nextCallTime) {
        // Generate new call
        hasActiveCall = true;
        callTimer = 0;
        
        // Random call data
        currentCallLocation = callLocations[irandom(array_length(callLocations) - 1)];
        currentCallText = callMessages[irandom(array_length(callMessages) - 1)];
        
        show_debug_message("New call received: " + currentCallLocation);
    }
}
// Reposition tasks every frame (for smooth alignment)
event_user(0);
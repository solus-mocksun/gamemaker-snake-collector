/// @description Insert description here
// You can write your code in this editor

if(!hasActiveCall) {
    exit;
}
var mouseGuiX = device_mouse_x_to_gui(0);
var mouseGuiY = device_mouse_y_to_gui(0);
// Get GUI dimensions
var guiWidth = display_get_gui_width();
var guiHeight = display_get_gui_height();
var boxX = guiWidth / 2;
var boxY = guiHeight / 2;

// Check ACCEPT button
if(point_in_rectangle(
    mouseGuiX, mouseGuiY,  // Changed from mouse_x, mouse_y
    boxX + acceptButtonX - buttonWidth,
    boxY + acceptButtonY - buttonHeight,
    boxX + acceptButtonX + buttonWidth,
    boxY + acceptButtonY + buttonHeight
)) {
    // Accept call - spawn marker
    var markerX = random_range(200, room_width - 200);
    var markerY = random_range(200, room_height - 200);
    var markerColor = markerColors[irandom(array_length(markerColors) - 1)];
    
    var newMarker = instance_create_layer(markerX, markerY, "Instances", oMarker);
    newMarker.markerColor = markerColor;
    newMarker.locationName = currentCallLocation;
    newMarker.taskTimer = 180 * 60;
    
    // Create task card
    var newTask = instance_create_layer(0, 0, "Instances", oTask);
    newTask.markerInstance = newMarker;
    newTask.markerColor = markerColor;
    newTask.taskTimer = 180 * 60;
    
    // Close interface
    hasActiveCall = false;
    nextCallTime = irandom_range(callDelayMin, callDelayMax);
    
    // Update all task positions
    with(oTaskMan) {
        event_user(0); // Call repositioning event
    }
}

// Check REJECT button
// Check REJECT button
if(point_in_rectangle(
    mouseGuiX, mouseGuiY,
    boxX + rejectButtonX - buttonWidth,
    boxY + rejectButtonY - buttonHeight,
    boxX + rejectButtonX + buttonWidth,
    boxY + rejectButtonY + buttonHeight
)) {
    // Reject call - give bad rating
    show_debug_message("Call rejected!");
    
    // CREATE RATING for rejection (ALWAYS 1 star)
    var rating = instance_create_layer(0, 0, "Instances", oRating);
    rating.stars = 1;
    rating.ratingType = "reject";
    
    rating.reviewText = choose(
        "Left my family to die. 1 star.",
        "Refused to help! Unbelievable!",
        "Said NO to my emergency?!",
        "Turned us away. Disgusting.",
        "Wouldn't even come. Horrible service.",
        "Rejected my call for help. Never again."
    );
    
    // Add to global rating system
    if(instance_exists(oRatingTracker)) {
        oRatingTracker.totalRatings++;
        oRatingTracker.totalStars += 1;
    }
    
    // Close interface
    hasActiveCall = false;
    nextCallTime = irandom_range(callDelayMin, callDelayMax);
}
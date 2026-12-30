
// Get GUI mouse coordinates
var mouseGuiX = device_mouse_x_to_gui(0);
var mouseGuiY = device_mouse_y_to_gui(0);

// Check hover
var taskSize = 80;
isHovering = point_in_rectangle(
    mouseGuiX, mouseGuiY,
    actualX, actualY,
    actualX + taskSize, actualY + taskSize
);

// Hover scale
if(isHovering) {
    hoverScale = lerp(hoverScale, 0.1, 0.2);
} else {
    hoverScale = lerp(hoverScale, 0, 0.2);
}
// Check hover
var taskSize = 80;
isHovering = point_in_rectangle(
    mouseGuiX, mouseGuiY,
    actualX, actualY,
    actualX + taskSize, actualY + taskSize
);

// Click to select/deselect
if(mouse_check_button_pressed(mb_left) && isHovering && state == TASK_STATE.ACTIVE) {
    // Deselect all other tasks
    with(oTask) {
        if(id != other.id) {
            isSelected = false;
        }
    }
    
    // Toggle this task
    isSelected = !isSelected;
}
// Handle state
switch(state) {
    case TASK_STATE.APPEARING:
        animTimer++;
        scale = animTimer / animDuration;
        
        if(animTimer >= animDuration) {
            state = TASK_STATE.ACTIVE;
            scale = 1;
        }
        break;
        
    case TASK_STATE.ACTIVE:
        // Countdown timer
        if(instance_exists(markerInstance)) {
            taskTimer = markerInstance.taskTimer;
            
            // Check if marker was reached
            if(!markerInstance.isActive) {
                state = TASK_STATE.COMPLETING;
                animTimer = 0;
            }
        } else {
            // Marker doesn't exist - task expired
            state = TASK_STATE.EXPIRING;
            animTimer = 0;
        }
        
        // Check if time ran out
        if(taskTimer <= 0) {
            state = TASK_STATE.EXPIRING;
            animTimer = 0;
        }
		
		// Check if marker was reached (SUCCESS)
    if(!markerInstance.isActive) {
        state = TASK_STATE.COMPLETING;
        animTimer = 0;
        
        // CREATE RATING for success (ALWAYS 4-5 stars)
        var rating = instance_create_layer(0, 0, "Instances", oRating);
        rating.stars = choose(4, 5); // Only 4 or 5 stars for wins
        rating.ratingType = "success";
        
        if(rating.stars == 5) {
            rating.reviewText = choose(
                "Fast execution, love it!",
                "Amazing service! The snake is gone!",
                "Quick and professional. Highly recommend!",
                "Perfect! My family is safe now!",
                "Great job! Will call again if needed!"
            );
        } else {
            rating.reviewText = choose(
                "Good job, but took a while.",
                "Snake removed successfully. Thanks!",
                "Pretty good service overall."
            );
        }
        
        // Add to global rating system
        if(instance_exists(oRatingTracker)) {
            oRatingTracker.totalRatings++;
            oRatingTracker.totalStars += rating.stars;
        }
    }
    
    // Check if time ran out (EXPIRED - ALWAYS 1 star)
    if(taskTimer <= 0) {
        state = TASK_STATE.EXPIRING;
        animTimer = 0;
        
        // CREATE RATING for expired (ALWAYS 1 star)
        var rating = instance_create_layer(0, 0, "Instances", oRating);
        rating.stars = 1;
        rating.ratingType = "expire";
        
        rating.reviewText = choose(
            "Never arrived. Bad.",
            "Where were you?! Unacceptable!",
            "Waited forever. Snake escaped.",
            "Terrible service. Never showed up!",
            "Do NOT recommend. No show."
        );
        
        // Add to global rating system
        if(instance_exists(oRatingTracker)) {
            oRatingTracker.totalRatings++;
            oRatingTracker.totalStars += 1;
        }
    }
    break;
        
    case TASK_STATE.COMPLETING:
        animTimer++;
        // Scale up then fade
        scale = 1 + (animTimer / animDuration) * 0.5;
        
        if(animTimer >= animDuration) {
            state = TASK_STATE.DEAD;
        }
        break;
        
    case TASK_STATE.EXPIRING:
        animTimer++;
        // Shake and shrink
        scale = 1 - (animTimer / animDuration);
        
        if(animTimer >= animDuration) {
            state = TASK_STATE.DEAD;
        }
        break;
        
    case TASK_STATE.DEAD:
        instance_destroy();
        break;
}

// Smooth movement to target position
actualX = lerp(actualX, targetX, 0.15);
actualY = lerp(actualY, targetY, 0.15);


// ============================================
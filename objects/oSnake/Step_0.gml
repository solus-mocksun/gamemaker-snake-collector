
animationCounter++;

if(animationCounter >= animationSpeed) {
    animationCounter = 0;
    
    if(isAttacking) {
        // Attack animation (5-9)
        currentFrame++;
        if(currentFrame > attackFrameEnd) {
            currentFrame = idleFrameStart;
            isAttacking = false;
        }
    } else {
        // Idle animation (0-4)
        currentFrame++;
        if(currentFrame > idleFrameEnd) {
            currentFrame = idleFrameStart;
        }
    }
    
    image_index = currentFrame;
}

// Check if snake is dead
if(hp <= 0) {
    show_debug_message("Snake defeated! Player wins!");
    
    // Find the task associated with this battle
    with(oTask) {
        if(instance_exists(markerInstance) && markerInstance == other.linkedMarker) {
            // Mark as completed
            markerInstance.isActive = false;
        }
    }
    
    room_goto(rmMap);
}
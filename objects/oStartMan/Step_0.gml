
// Check if animation has played once
if(!animationPlayed) {
    if(image_index >= image_number - 1) {
        // Animation finished
        animationPlayed = true;
        image_speed = 0;
        image_index = image_number - 1; // Lock to last frame
        show_debug_message("Animation complete, starting idle");
    }
} else {
    // Idle animation - alternate between last 2 frames
    idleTimer++;
    if(idleTimer >= idleDelay) {
        idleTimer = 0;
        
        if(showLastFrame) {
            image_index = image_number - 1; // Last frame
        } else {
            image_index = image_number - 2; // Second to last frame
        }
        
        showLastFrame = !showLastFrame;
    }
}

// Typewriter text effect
if(!textFinished) {
    textIndex += textSpeed;
    if(textIndex >= string_length(fullText)) {
        textIndex = string_length(fullText);
        textFinished = true;
        canAdvance = true;
    }
    displayText = string_copy(fullText, 1, floor(textIndex));
}

// Allow advance after delay
if(advanceDelay > 0) {
    advanceDelay--;
    if(advanceDelay == 0) {
        canAdvance = true;
    }
}

// Click to advance
if(canAdvance && mouse_check_button_pressed(mb_left)) {
    
    if(!textFinished) {
        // Skip to end of text
        textIndex = string_length(fullText);
        displayText = fullText;
        textFinished = true;
    } else {
        // Advance to next page
        currentPage++;
        
        if(currentPage >= maxPages) {
            // Go to next room (battle room)
            room_goto(rmMap);
        } else {
            // Load next page
            currentSprite = pageSprites[currentPage];
            sprite_index = currentSprite;
            image_speed = 1;
            image_index = 0;
            
            animationPlayed = false;
            idleTimer = 0;
            showLastFrame = true;
            
            fullText = pageText[currentPage];
            displayText = "";
            textIndex = 0;
            textFinished = false;
            canAdvance = false;
            advanceDelay = 30;
            
            show_debug_message("Advanced to page " + string(currentPage + 1));
        }
    }
}


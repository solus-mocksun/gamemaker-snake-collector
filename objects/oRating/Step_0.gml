
// Fade in animation
alpha = lerp(alpha, targetAlpha, 0.1);
scale = lerp(scale, targetScale, 0.15);

// Countdown display timer
if(displayTimer > 0) {
    displayTimer--;
} else {
    // Fade out
    targetAlpha = 0;
    targetScale = 0.5;
    
    if(alpha < 0.1) {
        instance_destroy();
    }
}


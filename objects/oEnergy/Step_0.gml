
// Smooth movement to final position
x = lerp(x, finalX, 0.15);
y = lerp(y, finalY, 0.15);

// Rolling animation - cycle through sprites rapidly
if(isAnimating) {
    animationFrame++;
    if(animationFrame >= animationSpeed) {
        animationFrame = 0;
        
        // Randomly switch sprite during animation
        var rand = irandom(3);
        switch(rand) {
            case 0: sprite_index = sEnergyRed; break;
            case 1: sprite_index = sEnergyBlue; break;
            case 2: sprite_index = sEnergyYellow; break;
            case 3: sprite_index = sEnergyWhite; break;
        }
    }
}

// Only allow reroll selection during ROLLING state (after animation)
if(oEnergyMan.state != ENERGY_STATE.ROLLING || oEnergyMan.isAnimating) {
    exit;
}

// Hover effect for reroll selection
if(position_meeting(mouse_x, mouse_y, id) && !isUsed) {
    hover_counter = min(hover_counter + 1, 5);
} else {
    hover_counter = max(hover_counter - 1, 0);
}

// Click to select for reroll
if(mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)) {
    isChosen = !isChosen;
    show_debug_message("Energy selected for reroll: " + energyType);
}


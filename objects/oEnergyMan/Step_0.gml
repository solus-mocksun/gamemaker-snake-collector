
// Handle rolling animation
if(isAnimating) {
    animationTimer++;
    
    if(animationTimer >= animationDuration) {
        // Animation complete - lock in final values
        isAnimating = false;
        
        with(oEnergy) {
            // ONLY set final value if this dice was animating
            if(isAnimating) {
                isAnimating = false;
                
                // Set final sprite based on random roll
                var rand = random(100);
                if(rand < 30) {
                    sprite_index = sEnergyRed;
                    energyType = "red";
                } else if(rand < 60) {
                    sprite_index = sEnergyBlue;
                    energyType = "blue";
                } else if(rand < 90) {
                    sprite_index = sEnergyYellow;
                    energyType = "yellow";
                } else {
                    sprite_index = sEnergyWhite;
                    energyType = "white";
                }
                
                // DESELECT after reroll
                isChosen = false;
                
                show_debug_message("Dice rerolled to: " + energyType);
            }
        }
        
        show_debug_message("Rolling animation complete");
    }
}

// Move dice to left side when locked
if(state == ENERGY_STATE.LOCKED) {
    var spacing = 70;
    var currentY = leftY;
    
    for(var i = 0; i < ds_list_size(energyList); i++) {
        var energy = energyList[| i];
        energy.finalX = leftX;
        energy.finalY = currentY;
        currentY += spacing;
    }
}


// ===============================
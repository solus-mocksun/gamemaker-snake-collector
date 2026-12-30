
if(position_meeting(mouse_x, mouse_y, id)) {
    if(instance_exists(oEnergyMan) && oEnergyMan.state == ENERGY_STATE.ROLLING && !oEnergyMan.isAnimating) {
        
        show_debug_message(">>> REROLL CLICKED <<<");
        reroll_numb--;
        // Start animation for selected dice
        var hasSelected = false;
        with(oEnergy) {
            if(isChosen) {
                hasSelected = true;
                isAnimating = true;
                animationFrame = 0;
            }
        }
        
        // Only start animation if there are selected dice
        if(hasSelected) {
            oEnergyMan.isAnimating = true;
            oEnergyMan.animationTimer = 0;
            show_debug_message("Starting reroll animation");
        } else {
            show_debug_message("No dice selected for reroll!");
        }
    }
}


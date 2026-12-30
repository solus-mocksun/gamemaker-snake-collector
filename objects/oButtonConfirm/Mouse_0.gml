
if(point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)) {
    
    // Don't allow confirm during animation
    if(instance_exists(oEnergyMan) && oEnergyMan.isAnimating) {
        exit;
    }
    
    if(instance_exists(oEnergyMan) && oEnergyMan.state == ENERGY_STATE.ROLLING) {
        show_debug_message(">>> CONFIRM CLICKED <<<");
        
        // Lock energy state
        oEnergyMan.state = ENERGY_STATE.LOCKED;
        oMan.state = BATTLE_STATE.DEAL;
        
        // Clear any selections
        with(oEnergy) {
            isChosen = false;
        }
        
        show_debug_message("Energy locked - moving dice to left side");
    }
}

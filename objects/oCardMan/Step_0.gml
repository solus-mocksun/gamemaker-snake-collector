
// Add to oCardMan - STEP EVENT

if(mouse_check_button_pressed(mb_left)) {
    // Check if clicked on empty space (not on a card)
    var clickedCard = instance_position(mouse_x, mouse_y, oCard);
    
    if(clickedCard == noone && selectedCard != noone) {
        // Deselect all cards
        with(oCard) {
            isSelected = false;
        }
        selectedCard = noone;
        
        // Clear energy highlights
        with(oEnergy) {
            if(oEnergyMan.state == ENERGY_STATE.LOCKED) {
                isChosen = false;
            }
        }
        
        show_debug_message("Card deselected");
    }
}

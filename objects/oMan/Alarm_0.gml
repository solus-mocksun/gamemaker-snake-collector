
if(state == BATTLE_STATE.SNAKE_TURN) {
	snakeHasAttacked = false;
    show_debug_message(">>> NEW TURN STARTING <<<");
    
    // Reset card dealt flag
    if(instance_exists(oCardMan)) {
        oCardMan.cardsDealt = false;
    }
    
    // Go back to START
    state = BATTLE_STATE.START;
    
    // Roll energy again
    if(instance_exists(oEnergyMan)) {
        with(oEnergyMan) {
            event_user(0); // This rolls the dice
        }
    }
	
	//reset deck
	with (oCard) instance_destroy();
	with (oCardMan){
		instance_destroy();	
	}
	instance_create_layer(x, y, "Instances", oCardMan);
}

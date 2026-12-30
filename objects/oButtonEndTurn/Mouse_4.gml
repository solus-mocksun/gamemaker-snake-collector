
if(position_meeting(mouse_x, mouse_y, id)) {
    if(oMan.state == BATTLE_STATE.PLAYER_TURN) {
        // Click animation
        hoverScale = 0.9;
		oButtonReroll.reroll_numb = 2;
        
        show_debug_message(">>> END TURN CLICKED <<<");
        
        // Go to snake turn
        oMan.state = BATTLE_STATE.SNAKE_TURN;
    }
}

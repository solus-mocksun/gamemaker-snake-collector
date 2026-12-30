
// Draw black background during rolling/reroll
if(state == BATTLE_STATE.START || state == BATTLE_STATE.REROLL) {
    if(instance_exists(oEnergyMan) && oEnergyMan.state == ENERGY_STATE.ROLLING) {
        // Draw dark background over everything
        draw_set_alpha(0.85);
        draw_set_color(c_black);
        draw_rectangle(0, 0, room_width, room_height, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
        
        // Dice and buttons draw after this automatically
    }
}

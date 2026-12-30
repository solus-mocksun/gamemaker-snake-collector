// Draw the card sprite
draw_self();

// Draw description when hovering
if(hover_counter > 0 && cardState == CARD_STATE.HAND) {
    // Description box position (above card)
    var descX = x;
    var descY = y - 110;
    var descWidth = 180;
    var descHeight = 60;
    
    // Draw description background
    draw_set_alpha(0.9);
    draw_set_color(c_black);
    draw_rectangle(descX - descWidth/2, descY - descHeight/2, descX + descWidth/2, descY + descHeight/2, false);
    draw_set_alpha(1);
    
    // Draw border
    draw_set_color(c_white);
    draw_rectangle(descX - descWidth/2, descY - descHeight/2, descX + descWidth/2, descY + descHeight/2, true);
    
    // Draw description text
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text_ext(descX, descY, description, 12, descWidth - 10);
    
    // Reset
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
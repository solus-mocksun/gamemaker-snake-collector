
// Draw the energy sprite
draw_self();

// Draw reroll selection (cyan border)
if(isChosen && oEnergyMan.state == ENERGY_STATE.ROLLING && !oEnergyMan.isAnimating) {
    draw_set_color(c_aqua);
    draw_set_alpha(0.6);
    draw_circle(x, y, sprite_width/2 + 5, false);
    draw_set_alpha(1);
    
    for(var i = 0; i < 3; i++) {
        draw_circle(x, y, sprite_width/2 + 3 + i, true);
    }
    draw_set_color(c_white);
}

// Draw card energy requirement highlight (VALID - green)
if(highlightType == "valid") {
    draw_set_color(c_lime);
    draw_set_alpha(0.5);
    draw_circle(x, y, sprite_width/2 + 8, false);
    draw_set_alpha(1);
    
    for(var i = 0; i < 4; i++) {
        draw_circle(x, y, sprite_width/2 + 5 + i, true);
    }
    draw_set_color(c_white);
}

// Draw card energy requirement highlight (INVALID - red)
if(highlightType == "invalid") {
    draw_set_color(c_red);
    draw_set_alpha(0.5);
    draw_circle(x, y, sprite_width/2 + 8, false);
    draw_set_alpha(1);
    
    for(var i = 0; i < 4; i++) {
        draw_circle(x, y, sprite_width/2 + 5 + i, true);
    }
    draw_set_color(c_white);
}

// Draw dimmed if used
if(isUsed) {
    draw_set_alpha(0.3);
    draw_self();
    draw_set_alpha(1);
    
    // Draw X over used energy
    draw_set_color(c_red);
    draw_line_width(x - 15, y - 15, x + 15, y + 15, 3);
    draw_line_width(x + 15, y - 15, x - 15, y + 15, 3);
    draw_set_color(c_white);
}


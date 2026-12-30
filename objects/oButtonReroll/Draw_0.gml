
// Only draw if in ROLLING state and not animating
if(!instance_exists(oEnergyMan) || oEnergyMan.state != ENERGY_STATE.ROLLING) {
    exit; // Don't draw when locked
}

draw_self();

// Hover effect
if(point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)) {
    draw_set_alpha(0.4);
    draw_set_color(c_yellow);
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
}

// Dim button during animation
if(oEnergyMan.isAnimating) {
    draw_set_alpha(0.5);
    draw_set_color(c_gray);
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
}

// ======================================
// re roll numb left. 
draw_set_font(fntUI_Small);
draw_set_alpha(0.5);
draw_set_halign(fa_center);
draw_set_color(c_white);
draw_text(x + 0, y + 50, "rerolls left: " + string(reroll_numb));
draw_set_alpha(1);
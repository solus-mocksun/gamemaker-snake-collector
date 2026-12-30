/// @description Insert description here
// You can write your code in this editor

// Only draw during ROLLING state
if(!instance_exists(oEnergyMan) || oEnergyMan.state != ENERGY_STATE.ROLLING) {
    exit;
}

draw_self();

// Hover effect
if(point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)) {
    draw_set_alpha(0.4);
    draw_set_color(c_lime);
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

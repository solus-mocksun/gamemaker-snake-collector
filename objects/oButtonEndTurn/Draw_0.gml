var hover = position_meeting(mouse_x, mouse_y, id);

// Update hover scale smoothly
hoverScale = lerp(hoverScale, hover ? 1.1 : 1.0, 0.2);
hoverAlpha = lerp(hoverAlpha, hover ? 1.0 : 0.8, 0.2);

// Draw shadow when hovering
if (hover) {
    draw_set_alpha(0.3);
    draw_sprite_ext(sButtonEndTurn, 0, x + 3, y + 3, hoverScale, hoverScale, 0, c_black, 1);
    draw_set_alpha(1);
}

// Draw button sprite
draw_sprite_ext(sButtonEndTurn, 0, x, y, hoverScale, hoverScale, 0, c_white, hoverAlpha);

// Draw button text
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);
draw_text_transformed(x, y, "END TURN", hoverScale, hoverScale, 0);

// Reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
draw_set_color(c_white);
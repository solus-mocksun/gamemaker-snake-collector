
// Draw the snake sprite
draw_self();

// Draw HP bar
draw_set_color(c_black);
draw_rectangle(x - 50, y - 80, x + 50, y - 70, false);
draw_set_color(c_red);
draw_rectangle(x - 50, y - 80, x + 50, y - 70, false);
draw_set_color(c_lime);
var hpPercent = hp / maxHp;
draw_rectangle(x - 50, y - 80, x - 50 + (100 * hpPercent), y - 70, false);

// Draw HP text
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(x, y - 75, string(hp) + "/" + string(maxHp));
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// Show active debuff
if(debuffMultiplier < 1) {
    draw_set_color(c_purple);
    draw_text(x - 40, y + 60, "DEBUFF: " + string(round((1 - debuffMultiplier) * 100)) + "%");
}

draw_set_color(c_white);

// Don't draw the player sprite - it's in the background
// Just draw HP bar on top of existing background sprite

// HP bar position (adjust these to match where your white square is)


var hpBarX = x;
var hpBarY = y;
var hpBarWidth = 800
var hpBarHeight = 50;

// Draw red background (empty health)
draw_set_color(make_colour_rgb(200,200,200));
draw_rectangle(hpBarX, hpBarY, hpBarX + hpBarWidth, hpBarY + hpBarHeight, false);

// Draw green bar (current health)
draw_set_color(make_colour_rgb(100,100,100));
var hpPercent = hp / maxHp;
draw_rectangle(hpBarX, hpBarY, hpBarX + (hpBarWidth * hpPercent), hpBarY + hpBarHeight, false);

// Draw HP text
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(hpBarX + hpBarWidth/2, hpBarY + hpBarHeight/2, string(hp) + "/" + string(maxHp));

// Reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

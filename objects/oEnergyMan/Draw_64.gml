/// @description Insert description here
// You can write your code in this editor
if (state == ENERGY_STATE.ROLLING){
	// === ROLLING STATE GUI ===

var sw = display_get_gui_width();
var sh = display_get_gui_height();

// "Select energy to reroll" label
draw_set_font(fntUI_Medium);  // swap with your font
draw_set_halign(fa_center);
draw_set_color(c_white);
draw_text(sw/2, sh/2 - 80, "Select energy to reroll");

// Tips line underneath
draw_set_font(fntUI_Small);
draw_set_alpha(0.6);

var tip_y = sh/2+30;
var tip_x = sw/2 - 220;
var tip_spacing = 200;

// Red tip
draw_set_color(make_color_rgb(224, 112, 112));
draw_text(tip_x,                 tip_y, "red = attack");

// Blue tip
draw_set_color(make_color_rgb(106, 171, 240));
draw_text(tip_x + tip_spacing,   tip_y, "blue = defence");

// Yellow tip
draw_set_color(make_color_rgb(232, 200, 74));
draw_text(tip_x + tip_spacing*2, tip_y, "yellow = buff / debuff");

// Reset
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_color(c_white);
draw_set_font(EndFont);
	

}
draw_set_alpha(alpha);

// Darken background
draw_set_color(c_black);
draw_set_alpha(alpha * 0.6);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(alpha);

// Draw box background
draw_set_color(c_dkgray);
var x1 = x - (boxWidth / 2) * scale;
var y1 = y - (boxHeight / 2) * scale;
var x2 = x + (boxWidth / 2) * scale;
var y2 = y + (boxHeight / 2) * scale;

draw_rectangle(x1, y1, x2, y2, false);

// Draw border
draw_set_color(c_white);
draw_rectangle(x1, y1, x2, y2, true);

// First line: "X/5 stars" text
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

var starTextY = y - 50 * scale;
var starWord = stars == 1 ? "star" : "stars";
draw_text_transformed(x, starTextY, string(stars) + "/5 " + starWord, 1.5 * scale, 1.5 * scale, 0);

// Draw visual stars below the text
var starY = y - 20 * scale;
for(var i = 0; i < 5; i++) {
    var starX = x - 60 * scale + i * 30 * scale;
    var starColor = i < stars ? c_yellow : c_dkgray;
    
    draw_set_color(starColor);
    draw_text_transformed(starX, starY, "★", 2 * scale, 2 * scale, 0);
}

// Second line: Review text
draw_set_color(c_white);
draw_set_valign(fa_top);
draw_text_ext_transformed(x, y + 20 * scale, reviewText, 20 * scale, (boxWidth - 40) * scale, scale, scale, 0);

// Reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
draw_set_color(c_white);
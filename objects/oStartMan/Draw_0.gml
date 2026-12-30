// Draw background sprite
draw_self();

// Draw text box background (manual rectangle)
draw_set_color(c_black);
draw_set_alpha(0.7);
draw_rectangle(
    textBoxX - textBoxWidth/2, 
    textBoxY - textBoxHeight/2,
    textBoxX + textBoxWidth/2, 
    textBoxY + textBoxHeight/2, 
    false
);
draw_set_alpha(1);

// Draw text box border
draw_set_color(c_white);
draw_rectangle(
    textBoxX - textBoxWidth/2, 
    textBoxY - textBoxHeight/2,
    textBoxX + textBoxWidth/2, 
    textBoxY + textBoxHeight/2, 
    true
);

// Draw text
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_font (IntroFont);

// Word wrap the text
var textWidth = textBoxWidth - 40;
draw_text_ext(textBoxX, textBoxY, displayText, 20, textWidth);

// Draw continue indicator if text is finished
if(textFinished) {
	draw_set_font (IntroCont);
    draw_set_alpha(0.5 + sin(current_time / 200) * 0.5);
    draw_text(textBoxX, textBoxY + textBoxHeight / 2 - 25, "[Click to continue]");
    draw_set_alpha(1);
}

// Draw page counter
draw_set_halign(fa_right);
draw_set_valign(fa_top);
draw_text(room_width - 20, 20, "Page " + string(currentPage + 1) + "/" + string(maxPages));

// Reset draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

// Only draw interface if there's an active call
if(!hasActiveCall) {
    exit;
}

// Convert mouse to GUI coordinates
var mouseGuiX = device_mouse_x_to_gui(0);
var mouseGuiY = device_mouse_y_to_gui(0);

// Get GUI dimensions
var guiWidth = display_get_gui_width();
var guiHeight = display_get_gui_height();

// Darken background
draw_set_alpha(0.5);
draw_set_color(c_black);
draw_rectangle(0, 0, guiWidth, guiHeight, false);
draw_set_alpha(1);

// Draw interface box
var boxX = guiWidth / 2;
var boxY = guiHeight / 2;

draw_set_color(c_dkgray);
draw_rectangle(
    boxX - interfaceWidth/2,
    boxY - interfaceHeight/2,
    boxX + interfaceWidth/2,
    boxY + interfaceHeight/2,
    false
);

// Draw border
draw_set_color(c_white);
draw_rectangle(
    boxX - interfaceWidth/2,
    boxY - interfaceHeight/2,
    boxX + interfaceWidth/2,
    boxY + interfaceHeight/2,
    true
);

// Draw title
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_yellow);
draw_text(boxX, boxY - interfaceHeight/2 + 20, "INCOMING CALL");

// Draw location
draw_set_color(c_white);
draw_text(boxX, boxY - interfaceHeight/2 + 50, "Location: " + currentCallLocation);

// Draw message
draw_set_valign(fa_middle);
draw_text_ext(boxX, boxY - 10, currentCallText, 20, interfaceWidth - 40);

// Draw ACCEPT button
var acceptHover = point_in_rectangle(
    mouseGuiX, mouseGuiY,  // Changed from mouse_x, mouse_y
    boxX + acceptButtonX - buttonWidth,
    boxY + acceptButtonY - buttonHeight,
    boxX + acceptButtonX + buttonWidth,
    boxY + acceptButtonY + buttonHeight
);

draw_set_color(acceptHover ? c_lime : c_green);
draw_rectangle(
    boxX + acceptButtonX - buttonWidth,
    boxY + acceptButtonY - buttonHeight,
    boxX + acceptButtonX + buttonWidth,
    boxY + acceptButtonY + buttonHeight,
    false
);

draw_set_color(c_black);
draw_rectangle(
    boxX + acceptButtonX - buttonWidth,
    boxY + acceptButtonY - buttonHeight,
    boxX + acceptButtonX + buttonWidth,
    boxY + acceptButtonY + buttonHeight,
    true
);

draw_set_color(c_white);
draw_text(boxX + acceptButtonX, boxY + acceptButtonY, "ACCEPT");

// Draw REJECT button
var rejectHover = point_in_rectangle(
    mouseGuiX, mouseGuiY,
    boxX + rejectButtonX - buttonWidth,
    boxY + rejectButtonY - buttonHeight,
    boxX + rejectButtonX + buttonWidth,
    boxY + rejectButtonY + buttonHeight
);

draw_set_color(rejectHover ? c_red : c_maroon);
draw_rectangle(
    boxX + rejectButtonX - buttonWidth,
    boxY + rejectButtonY - buttonHeight,
    boxX + rejectButtonX + buttonWidth,
    boxY + rejectButtonY + buttonHeight,
    false
);

draw_set_color(c_black);
draw_rectangle(
    boxX + rejectButtonX - buttonWidth,
    boxY + rejectButtonY - buttonHeight,
    boxX + rejectButtonX + buttonWidth,
    boxY + rejectButtonY + buttonHeight,
    true
);

draw_set_color(c_white);
draw_text(boxX + rejectButtonX, boxY + rejectButtonY, "REJECT");



// Reset draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

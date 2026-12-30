if(isActive) {
    // Draw pulsing outer circle
    draw_set_alpha(0.3 + sin(current_time / 300) * 0.2);
    draw_set_color(markerColor);
    draw_circle(x, y, markerRadius * 1.5, false);
    draw_set_alpha(1);
    
    // Draw main circle
    draw_set_color(markerColor);
    draw_circle(x, y, markerRadius, false);
    
    // Draw border
    draw_set_color(c_white);
    draw_circle(x, y, markerRadius, true);
    
    // Get camera angle and counter-rotate
    var cam_angle = camera_get_view_angle(view_camera[0]);
    
    // Draw "!" symbol (always upright)
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text_transformed(x, y, "!", 2, 2, -cam_angle);
    
    // Draw location name above marker (always upright)
    draw_set_valign(fa_bottom);
    var label_dist = markerRadius + 10;
    var label_x = x + lengthdir_x(label_dist, 90 - cam_angle);
    var label_y = y + lengthdir_y(label_dist, 90 - cam_angle);
    draw_text_transformed(label_x, label_y, locationName, 1, 1, -cam_angle);
    
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}
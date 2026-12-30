/// @description Insert description here
// You can write your code in this editor
// Minimap settings
var minimapX = 20;
var minimapY = display_get_gui_height() - 270; // Bottom left with margin
var minimapWidth = 200;
var minimapHeight = 200; // Aspect ratio: 4000x5000 → 200x250

// Draw minimap background
draw_set_alpha(0.7);
draw_set_color(c_black);
draw_rectangle(minimapX, minimapY, minimapX + minimapWidth, minimapY + minimapHeight, false);
draw_set_alpha(1);

// Draw minimap border
draw_set_color(c_white);
draw_rectangle(minimapX, minimapY, minimapX + minimapWidth, minimapY + minimapHeight, true);

// Draw car position on minimap
// Draw car as triangle/arrow on minimap
if(instance_exists(oCar)) {
    var carMinimapX = minimapX + (oCar.x / room_width) * minimapWidth;
    var carMinimapY = minimapY + (oCar.y / room_height) * minimapHeight;
    
    // Triangle size
    var triSize = 6;
    
    // Calculate triangle points (pointing in car's direction)
    var carAngle = oCar.image_angle;
    
    // Point 1 (front of arrow)
    var x1 = carMinimapX + lengthdir_x(triSize, carAngle);
    var y1 = carMinimapY + lengthdir_y(triSize, carAngle);
    
    // Point 2 (back left)
    var x2 = carMinimapX + lengthdir_x(triSize, carAngle + 150);
    var y2 = carMinimapY + lengthdir_y(triSize, carAngle + 150);
    
    // Point 3 (back right)
    var x3 = carMinimapX + lengthdir_x(triSize, carAngle - 150);
    var y3 = carMinimapY + lengthdir_y(triSize, carAngle - 150);
    
    // Draw triangle
    draw_set_color(c_lime);
    draw_triangle(x1, y1, x2, y2, x3, y3, false);
    
    // Draw outline
    draw_set_color(c_white);
    draw_triangle(x1, y1, x2, y2, x3, y3, true);
}

// Draw markers on minimap// Draw markers on minimap
with(oMarker) {
    if(isActive) {
        var markerMinimapX = minimapX + (x / room_width) * minimapWidth;
        var markerMinimapY = minimapY + (y / room_height) * minimapHeight;
        
        // Use the marker's color
        draw_set_color(markerColor);
        draw_circle(markerMinimapX, markerMinimapY, 3, false);
        
        // Pulsing effect with marker color
        draw_set_alpha(0.3 + sin(current_time / 200) * 0.3);
        draw_circle(markerMinimapX, markerMinimapY, 5, false);
        draw_set_alpha(1);
    }
}
// Draw minimap border
draw_set_color(c_white);
draw_rectangle(minimapX, minimapY, minimapX + minimapWidth, minimapY + minimapHeight, true);

// Draw line to selected task marker
with(oTask) {
    if(isSelected && instance_exists(markerInstance) && instance_exists(oCar)) {
        var carMinimapX = minimapX + (oCar.x / room_width) * minimapWidth;
        var carMinimapY = minimapY + (oCar.y / room_height) * minimapHeight;
        
        var markerMinimapX = minimapX + (markerInstance.x / room_width) * minimapWidth;
        var markerMinimapY = minimapY + (markerInstance.y / room_height) * minimapHeight;
        
        // Draw line
        draw_set_color(markerInstance.markerColor);
        draw_line_width(carMinimapX, carMinimapY, markerMinimapX, markerMinimapY, 2);
    }
}

// Draw car position on minimap
if(instance_exists(oCar)) {
    // ... existing car drawing code
}
// Reset draw settings
draw_set_color(c_white);
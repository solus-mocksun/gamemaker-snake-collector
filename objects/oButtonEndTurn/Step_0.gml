
// Smooth hover animation

pulseTimer += 0.05;
var pulse = 1 + sin(pulseTimer) * 0.05; // Gentle pulsing

if(position_meeting(mouse_x, mouse_y, id)) {
    hoverScale = lerp(hoverScale, 1.15 * pulse, 0.2);
    hoverAlpha = 1.0;
} else {
    hoverScale = lerp(hoverScale, 1.0, 0.2);
    hoverAlpha = 0.85;
}

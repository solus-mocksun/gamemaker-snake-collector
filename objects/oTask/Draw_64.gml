
if(state == TASK_STATE.DEAD) {
    exit;
}

var taskSize = 80;
var drawScale = scale + hoverScale;

// Center point for scaling
var centerX = actualX + taskSize / 2;
var centerY = actualY + taskSize / 2;

// Calculate scaled corners
var halfSize = (taskSize / 2) * drawScale;

// Draw background sprite (sTask)
draw_sprite_ext(
    sTask, 0,
    centerX, centerY,
    drawScale, drawScale,
    0,
    c_white,
    state == TASK_STATE.COMPLETING ? 1 - (animTimer / animDuration) : 1
);

// Draw colored circle
draw_set_color(markerColor);
draw_circle(centerX, centerY, 30 * drawScale, false);

// Draw white border
draw_set_color(c_white);
draw_circle(centerX, centerY, 30 * drawScale, true);

// Draw "!" in the circle
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);
draw_text_transformed(centerX, centerY, "!", 2 * drawScale, 2 * drawScale, 0);

// Draw timer below
draw_set_valign(fa_top);
var minutes = floor(taskTimer / 3600);
var seconds = floor((taskTimer % 3600) / 60);
var timerText = string(minutes) + ":" + (seconds < 10 ? "0" : "") + string(seconds);

// Timer color
if(taskTimer < 1800) {
    draw_set_color(c_red);
} else if(taskTimer < 3600) {
    draw_set_color(c_yellow);
} else {
    draw_set_color(c_white);
}

draw_text_transformed(centerX, centerY + halfSize + 10, timerText, 1.2 * drawScale, 1.2 * drawScale, 0);

// Shake effect when expiring
if(state == TASK_STATE.EXPIRING) {
    var shakeX = random_range(-5, 5) * (animTimer / animDuration);
    var shakeY = random_range(-5, 5) * (animTimer / animDuration);
    
    // Redraw with shake offset
    // (This is simplified - you'd add shake to centerX/centerY in all draws)
}

// Reset draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

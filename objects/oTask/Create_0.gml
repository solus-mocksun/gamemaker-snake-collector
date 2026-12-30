
// Task data
markerInstance = noone; // Reference to the oMarker on the map
markerColor = c_red;
taskTimer = 180 * 60; // 3 minutes

// Position and animation
targetX = 0;
targetY = 0;
actualX = 0;
actualY = 0;

// Animation states
enum TASK_STATE {
    APPEARING,
    ACTIVE,
    COMPLETING,
    EXPIRING,
    DEAD
}

state = TASK_STATE.APPEARING;
animTimer = 0;
animDuration = 30; // 0.5 seconds

// Scale animation
scale = 0;
targetScale = 1;

// Hover
hoverScale = 0;
isHovering = false;

// Set initial position (off-screen right)
var guiWidth = display_get_gui_width();
actualX = guiWidth + 100;
actualY = 20;

isSelected = false;
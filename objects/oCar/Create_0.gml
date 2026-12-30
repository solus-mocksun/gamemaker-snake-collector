
// Car properties
moveSpeed = 4;
rotationSpeed = 1;
direction = 90; // Facing right initially
image_angle = direction;

// Start position (center of map)
x = 2000;
y = 2500;

// Camera settings
cameraWidth = 1920; // Match your other rooms
cameraHeight = 1080; // Match your other rooms

camX = x;
camY = y;

// oCar - STEP EVENT - Replace camera code with:
var targetCamX = x - cameraWidth / 2;
var targetCamY = y - cameraHeight / 2;

// Smooth lerp
camX = lerp(camX, targetCamX, 0.1);
camY = lerp(camY, targetCamY, 0.1);

// Clamp
camX = clamp(camX, 0, room_width - cameraWidth);
camY = clamp(camY, 0, room_height - cameraHeight);

camera_set_view_pos(view_camera[0], camX, camY);



// Movement controls
var moveX = 0;
var moveY = 0;

// WASD or Arrow Keys
if(keyboard_check(vk_up) || keyboard_check(ord("W"))) {
    moveX = lengthdir_x(moveSpeed, image_angle);
    moveY = lengthdir_y(moveSpeed, image_angle);
}

if(keyboard_check(vk_down) || keyboard_check(ord("S"))) {
    moveX = lengthdir_x(-moveSpeed * 0.5, image_angle); // Reverse slower
    moveY = lengthdir_y(-moveSpeed * 0.5, image_angle);
}

// Rotation
if(keyboard_check(vk_left) || keyboard_check(ord("A"))) {
    image_angle += rotationSpeed;
    direction = image_angle;
}

if(keyboard_check(vk_right) || keyboard_check(ord("D"))) {
    image_angle -= rotationSpeed;
    direction = image_angle;
}

// Apply movement
x += moveX;
y += moveY;
// Update camera to follow car and rotate around it
var cam = view_camera[0];

// Camera rotates around car position
var camX = x - cameraWidth / 2;
var camY = y - cameraHeight / 2;

// Set camera position (car at center)
camera_set_view_pos(cam, camX, camY);

// Set camera angle (rotates around car)
camera_set_view_angle(cam, 90-image_angle);


var cam = view_camera[0];
var camX = camera_get_view_x(cam);
var camY = camera_get_view_y(cam);
var camAngle = camera_get_view_angle(cam);

var camCenterX = camX + cameraWidth / 2;
var camCenterY = camY + cameraHeight / 2;

var relX = x - camCenterX;
var relY = y - camCenterY;

var rotatedY = relX * dsin(-camAngle) + relY * dcos(-camAngle);
depth = -rotatedY - 10000;

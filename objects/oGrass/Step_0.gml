// Get camera info
if(instance_exists(oCar)) {
    var cam = view_camera[0];
    var camAngle = camera_get_view_angle(cam);
    
    // Rotate grass to match camera rotation
    image_angle = -camAngle;
    
    // Get camera position
    var camX = camera_get_view_x(cam);
    var camY = camera_get_view_y(cam);
    var camW = camera_get_view_width(cam);
    var camH = camera_get_view_height(cam);
    
    // Calculate camera center
    var camCenterX = camX + camW / 2;
    var camCenterY = camY + camH / 2;
    
    // Get relative position to camera center
    var relX = x - camCenterX;
    var relY = y - camCenterY;
    
    // Rotate this relative position by camera angle to get screen-space Y
    var rotatedY = relX * dsin(-camAngle) + relY * dcos(-camAngle);
    
    // Set depth based on rotated Y position
    depth = -rotatedY - 10000;
}

// Choose random grass sprite frame (0-3)
sprite_index = sGrass;
image_index = irandom(3); // Random frame 0, 1, 2, or 3
image_speed = 0; // Don't animate, stay on chosen frame

// Depth will be updated every frame based on camera
depth = -y;


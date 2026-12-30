
hp = 100;
maxHp = 100;
attackDmg = 15;
buffMultiplier = 1;
debuffMultiplier = 1;

// Animation
isAttacking = false;
animationSpeed = 8;
animationCounter = 0;
currentFrame = 0;

// Frame ranges
idleFrameStart = 0;
idleFrameEnd = 4;
attackFrameStart = 5;
attackFrameEnd = 9;

// Set sprite
sprite_index = choose(sSnake1, sSnake2, sSnake3, sSnake4, sSnake5);
image_speed = 0; // Manual control
image_index = 0;

x = room_width - 300;
y = room_height / 2;

//debag
 global.currentMarker = id;

linkedMarker = global.currentMarker;

// CREATE EVENT (add these)
enum ENERGY_STATE {
    ROLLING,
    WAITING,
    LOCKED
}

state = ENERGY_STATE.ROLLING;
energyList = ds_list_create();

// Animation variables
isAnimating = false;
animationTimer = 0;
animationDuration = 60; // 1 second of rolling animation

// Positions
centerX = room_width / 2;
centerY = room_height / 2;
leftX = 100;
leftY = 100;

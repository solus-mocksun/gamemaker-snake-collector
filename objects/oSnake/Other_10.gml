
// Start attack animation
isAttacking = true;
currentFrame = attackFrameStart;
image_index = attackFrameStart;

show_debug_message("Snake starts attack animation");

// Calculate damage
var finalDmg = attackDmg * buffMultiplier * debuffMultiplier;

// Deal damage to player after a delay (mid-animation)
alarm[0] = animationSpeed * 2; // Damage happens after 2 frames

// Store damage for alarm
damageToApply = finalDmg;
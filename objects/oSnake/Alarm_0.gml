
// Apply damage to player mid-attack animation
if(instance_exists(oPlayer)) {
    oPlayer.lastDamageTaken = damageToApply;
    with(oPlayer) {
        event_user(0); // Take damage
    }
    show_debug_message("Snake deals " + string(damageToApply) + " damage!");
}

// Reset multipliers after attack
debuffMultiplier = 1;
buffMultiplier = 1;

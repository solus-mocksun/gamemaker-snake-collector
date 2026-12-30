
// Use lastDamageTaken variable set by snake
var incomingDamage = lastDamageTaken;
var finalDamage = incomingDamage * (1 - defense);

hp -= finalDamage;

show_debug_message("Player takes " + string(finalDamage) + " damage!");

// Apply reflect damage if active
if(reflectDamage > 0) {
    with(oSnake) {
        hp -= other.reflectDamage * incomingDamage;
        show_debug_message("Snake takes " + string(other.reflectDamage * incomingDamage) + " reflect damage!");
    }
}

// Reset defense and reflect after being hit
defense = 0;
reflectDamage = 0;

// Check if dead
if(hp <= 0) {
    show_debug_message("Player defeated!");
    oMan.state = BATTLE_STATE.END;
    game_restart();
}

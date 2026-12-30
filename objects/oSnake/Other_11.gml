var card = other; // The card that was played

// Damage cards
if(card.dmg > 0) {
    var dmgTaken = card.dmg;
    hp -= dmgTaken;
    show_debug_message("Snake takes " + string(dmgTaken) + " damage!");
}

// Defense cards (would apply to player, placeholder here)
if(card.block > 0) {
    show_debug_message("Defense activated: " + string(card.block * 100) + "%");
}

// Buff card (would apply to player damage)
if(card.buffMult > 1) {
    show_debug_message("Player damage buffed by " + string(card.buffMult) + "x");
}

// Debuff card
if(card.debuff > 0) {
    debuffMultiplier = 1 - card.debuff;
    show_debug_message("Snake damage reduced by " + string(card.debuff * 100) + "%");
}

// Check if dead
if(hp <= 0) {
    show_debug_message("Snake defeated!");
    oMan.state = BATTLE_STATE.END;
}

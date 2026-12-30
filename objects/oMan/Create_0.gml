enum BATTLE_STATE {
    START,
    REROLL,
    DEAL,
    PLAYER_TURN,
    SNAKE_TURN,
    END
}

state = BATTLE_STATE.START;
energyAmount = 5; // Amount of energy to roll each turn
snakeHasAttacked = false;

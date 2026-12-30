switch(state) {
    case BATTLE_STATE.START:
        // Trigger energy rolling
        with(oEnergyMan) {
            event_user(0); // Roll energy
        }
        state = BATTLE_STATE.REROLL;
        break;
        
    case BATTLE_STATE.REROLL:
        // Wait for player to finish rerolling
        // Advance when player confirms
        break;
        case BATTLE_STATE.DEAL:
    if(instance_exists(oCardMan)) {
        with(oCardMan) {
            if(!cardsDealt) {
                // Deal cards
                for(var i = 0; i < num_cards; i++) {
                    if(ds_list_size(deck) > 0) {
                        var card = deck[| 0];
                        ds_list_delete(deck, 0);
                        ds_list_add(playerHand, card);
                        card.cardState = CARD_STATE.HAND;
                        
                        // Set card to start at deck position
                        card.x = deck_x;
                        card.y = deck_y + (ds_list_size(playerHand) - 1) * 10;
                    }
                }
                
                // Position all cards in hand (centered)
                var handSize = ds_list_size(playerHand);
                for(var i = 0; i < handSize; i++) {
                    var card = playerHand[| i];
                    card.targetX = oCardMan.deck_x - (handSize * hand_x_offset+100) + i * hand_x_offset;
                    card.targetY = room_height - 120;
                }
                
                cardsDealt = true;
            }
        }
    }
    state = BATTLE_STATE.PLAYER_TURN;
    break;
        
    case BATTLE_STATE.PLAYER_TURN:
        // Wait for player to play cards
        break;
        

case BATTLE_STATE.SNAKE_TURN:
    if(!snakeHasAttacked && instance_exists(oSnake) && instance_exists(oPlayer)) {
        with(oSnake) {
            event_user(0); // Attack player
        }
        snakeHasAttacked = true;
        alarm[0] = 60; // Move this INSIDE the if statement
    }
    break;
    case BATTLE_STATE.END:
        // Battle over
		room_goto(rmEndFight);
        break;
}

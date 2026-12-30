// Show card back in deck, face in hand

// Update sprite based on state
if(cardState == CARD_STATE.DECK || cardState == CARD_STATE.DISCARD) {
    sprite_index = sCard; // Show card back
} else if(cardState == CARD_STATE.HAND || cardState == CARD_STATE.SELECTED) {
    sprite_index = faceSprite; // Show face sprite
}

// Smooth movement to target position
x = lerp(x, targetX, moveSpeed / 100);
y = lerp(y, targetY, moveSpeed / 100);

// Hover effect and highlighting// Hover effect
if(cardState == CARD_STATE.HAND) {
    if(position_meeting(mouse_x, mouse_y, id)) {
        hover_counter = min(hover_counter + 1, 10);
        targetY = room_height - 140; // Lift up
        
        // Clear highlights
        with(oEnergy) {
            highlightType = "none";
        }
        
        // Check if enough energy
        var hasEnough = false;
        with(oEnergyMan) {
            hasEnough = CheckEnergyCost(other.energyCost, other.energyType);
        }
        
        if(hasEnough) {
            // Green highlight - prioritize colored first
            var highlighted = 0;
            with(oEnergy) {
                if(!isUsed && highlighted < other.energyCost && energyType == other.energyType) {
                    highlightType = "valid";
                    highlighted++;
                }
            }
            // Then white
            with(oEnergy) {
                if(!isUsed && highlighted < other.energyCost && energyType == "white") {
                    highlightType = "valid";
                    highlighted++;
                }
            }
        } else {
            // Red highlight - not enough
            with(oEnergy) {
                if(!isUsed && (energyType == other.energyType || energyType == "white")) {
                    highlightType = "invalid";
                }
            }
        }
    } else {
        hover_counter = max(hover_counter - 1, 0);
        targetY = room_height - 120;
    }
}

// Click to play card
if(cardState == CARD_STATE.HAND && mouse_check_button_pressed(mb_left)) {
    if(position_meeting(mouse_x, mouse_y, id)) {
        
        // Check if enough energy
        var hasEnergy = false;
        with(oEnergyMan) {
            hasEnergy = CheckEnergyCost(other.energyCost, other.energyType);
        }
        
        if(hasEnergy) {
            // Consume energy (prioritize colored, then white)
            with(oEnergyMan) {
                var needed = other.energyCost;
                var type = other.energyType;
                
                // Colored energy first
                for(var i = 0; i < ds_list_size(energyList) && needed > 0; i++) {
                    var energy = energyList[| i];
                    if(!energy.isUsed && energy.energyType == type) {
                        with(energy) {
                            instance_destroy();
                        }
                        ds_list_delete(energyList, i);
                        i--;
                        needed--;
                    }
                }
                
                // White energy second
                for(var i = 0; i < ds_list_size(energyList) && needed > 0; i++) {
                    var energy = energyList[| i];
                    if(!energy.isUsed && energy.energyType == "white") {
                        with(energy) {
                            instance_destroy();
                        }
                        ds_list_delete(energyList, i);
                        i--;
                        needed--;
                    }
                }
            }
            
            // Clear highlights
            with(oEnergy) {
                highlightType = "none";
            }
            
            // Apply card effects
            if(dmg > 0) {
                with(oSnake) {
                    var totalDmg = other.dmg * (instance_exists(oPlayer) ? oPlayer.buffMultiplier : 1);
                    hp -= totalDmg;
                    show_debug_message("Snake takes " + string(totalDmg) + " damage!");
                    
                    if(hp <= 0) {
                        show_debug_message("Snake defeated!");
                        oMan.state = BATTLE_STATE.END;
                    }
                }
            }
            
            if(block > 0 && instance_exists(oPlayer)) {
                oPlayer.defense = block;
                show_debug_message("Defense activated: " + string(block * 100) + "%");
            }
            
            if(reflect > 0 && instance_exists(oPlayer)) {
                oPlayer.reflectDamage = reflect;
                show_debug_message("Reflect activated: " + string(reflect * 100) + "%");
            }
            
            if(buffMult > 1 && instance_exists(oPlayer)) {
                oPlayer.buffMultiplier = buffMult;
                show_debug_message("Player damage buffed by " + string(buffMult) + "x");
            }
            
            if(debuff > 0) {
                with(oSnake) {
                    debuffMultiplier = 1 - other.debuff;
                    show_debug_message("Snake damage reduced by " + string(other.debuff * 100) + "%");
                }
            }
            
            // Move to discard and draw new card
            // Move to discard and draw new card
with(oCardMan) {
    ds_list_add(discard, other.id);
    var index = ds_list_find_index(playerHand, other.id);
    if(index >= 0) {
        ds_list_delete(playerHand, index);
    }
    
    // Draw new card
    if(ds_list_size(deck) == 0) {
        ds_list_copy(deck, discard);
        ds_list_clear(discard);
        ds_list_shuffle(deck);
    }
    
    if(ds_list_size(deck) > 0) {
        var newCard = deck[| 0];
        ds_list_delete(deck, 0);
        ds_list_add(playerHand, newCard);
        
        newCard.cardState = CARD_STATE.HAND;
        
        // Position at deck first
        newCard.x = deck_x;
        newCard.y = deck_y;
    }
    
    // Reorganize ALL cards in hand with same offset as deal
    var handSize = ds_list_size(playerHand);
                for(var i = 0; i < handSize; i++) {
                    var card = playerHand[| i];
                    card.targetX = oCardMan.deck_x - (handSize * hand_x_offset+100) + i * hand_x_offset;
                    card.targetY = room_height - 120;
                }
}
            
            instance_destroy();
        } else {
            show_debug_message("Not enough energy to play card!");
        }
    }
}
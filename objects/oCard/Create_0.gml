
// CREATE EVENT (add to existing code)
hover_counter = 0;
moveSpeed = 5;
isChosen = false;
isSelected = false; // NEW: Track if this card is selected for preview

targetX = x;
targetY = y;

cardState = CARD_STATE.DECK;

// Card properties (set by oCardMan)
dmg = 0;
block = 0;
reflect = 0;
buffMult = 1;
debuff = 0;
energyCost = 1;
energyType = "red";
selectedCard = noone; // Tracks which card is waiting for second click

faceSprite = sprite_index; // Store the actual card sprite
sprite_index = sCard; // Start as card back
description = "";
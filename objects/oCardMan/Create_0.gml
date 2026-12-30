// CREATE EVENT
enum CARD_STATE {
    DECK,
    HAND,
    SELECTED,
    DISCARD
}
selectedCard = noone; // Track which card is currently selected

deck_x = 1800;
deck_y = room_height - 120;
hand_x_offset = 120; // Reduced from 120 (cards are 180 wide, so less overlap)
num_cards = 5;
totalcards = 20;
cardsDealt = false;

// Lists for card organization
deck = ds_list_create();
playerHand = ds_list_create();
discard = ds_list_create();
playerSelected = ds_list_create();

// Initialize deck with cards
for(var i = 0; i < totalcards; i++) {
    var card = instance_create_layer(x, y, "Instances", oCard);
    
    // Assign random card type
    var rand = irandom(6);
    switch(rand) {
        case 0: 
			card.sprite_index = sBasicAttack;
			card.faceSprite = sBasicAttack;
			card.dmg = 10;
			card.energyCost = 1;
			card.energyType = "red";
			card.description = "Deal 10 damage to the enemy.";
        case 1: card.sprite_index = sHeavyAttack;
		card.faceSprite = card.sprite_index;
		card.dmg = 25; card.energyCost = 2; card.energyType = "red"; 
		card.description = "Deal 25 damage to the enemy.";
		break;
        case 2: card.sprite_index = sUltAttack;
		card.faceSprite = card.sprite_index;
		card.dmg = 50; card.energyCost = 3; card.energyType = "red";
		card.description = "Deal 50 damage to the enemy.";
		break;
        case 3: card.sprite_index = sBasicDefend;
		card.faceSprite = card.sprite_index;
		card.block = 0.5; card.energyCost = 1; card.energyType = "blue";
		card.description = "block 50% dmg (not stackable)";
		break;
        case 4: card.sprite_index = sHeavyDefend;
		card.faceSprite = card.sprite_index;
		card.block = 1.0; card.reflect = 0.5; card.energyCost = 2; card.energyType = "blue";
		card.description = "block 100% dmg + reflect 50% dmg (not stackable)";
		break;
        case 5: card.sprite_index = sBuff;
		card.faceSprite = card.sprite_index;
		 card.buffMult = 1.5; card.energyCost = 1; card.energyType = "yellow";
		 card.description = "increase attack for 50%";
		 break;
        case 6: card.sprite_index = sDebuff;
		card.faceSprite = card.sprite_index;
		 card.debuff = 0.3; card.energyCost = 1; card.energyType = "yellow"; 
		 card.description = "decrease snake attack for 30%";
		 break;
    }
    
    card.cardState = CARD_STATE.DECK;
    ds_list_add(deck, card);
}

ds_list_shuffle(deck);

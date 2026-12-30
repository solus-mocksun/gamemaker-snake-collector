
// Clear current hand
ds_list_clear(playerHand);

// Deal cards from deck
for(var i = 0; i < num_cards; i++) {
    if(ds_list_size(deck) == 0) {
        // Reshuffle discard into deck
        ds_list_copy(deck, discard);
        ds_list_clear(discard);
        ds_list_shuffle(deck);
    }
    
    if(ds_list_size(deck) > 0) {
        var card = deck[| 0];
        ds_list_delete(deck, 0);
        ds_list_add(playerHand, card);
        
        card.cardState = CARD_STATE.HAND;
        card.targetX = room_width/2 - (handSize * hand_x_offset)/2 + (handSize - 1) * hand_x_offset;
		card.targetY = room_height - 120;
    }
}

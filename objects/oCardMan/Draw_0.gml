/// @description Insert description here
// You can write your code in this editor
// Draw cards in deck with Y offset
var deckSize = ds_list_size(deck);
for(var i = 0; i < deckSize; i++) {
    var card = deck[| i];
    card.targetY = deck_y - i * 1; // 10px offset per card for dimension
    card.targetX = deck_x;
}

if(room != rmMap) {
    exit;
}


// Draw rating display in top left
var displayX = 20;
var displayY = 20;

// Calculate average rating
var avgRating = totalRatings > 0 ? totalStars / totalRatings : 0;

// Convert to star sprite index (0-8)
// 0 = 1 star, 1 = 1.5 stars, 2 = 2 stars, etc.
var starIndex = 0;
if(avgRating >= 1) starIndex = 0;
if(avgRating >= 1.25) starIndex = 1;
if(avgRating >= 1.75) starIndex = 2;
if(avgRating >= 2.25) starIndex = 3;
if(avgRating >= 2.75) starIndex = 4;
if(avgRating >= 3.25) starIndex = 5;
if(avgRating >= 3.75) starIndex = 6;
if(avgRating >= 4.25) starIndex = 7;
if(avgRating >= 4.75) starIndex = 8;

// Draw star sprite
draw_sprite(sStars, starIndex, displayX, displayY);

// Draw review count below
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(displayX, displayY + sprite_get_height(sStars) + 5, 
    string(totalRatings) + " reviews");

// Draw exact rating
draw_text(displayX, displayY + sprite_get_height(sStars) + 25,
    string_format(avgRating, 1, 2) + " / 5.00");

draw_set_color(c_white);
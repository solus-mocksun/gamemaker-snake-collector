/// @description Insert description here
// You can write your code in this editor
// Check if player is dead
if(hp <= 0) {
    show_debug_message("Player defeated! Game Over!");
    
    // CREATE RATING for failure (ALWAYS 1-3 stars)
    var rating = instance_create_layer(0, 0, "Instances", oRating);
    rating.stars = irandom_range(1, 3); // Only 1, 2, or 3 stars for losses
    rating.ratingType = "fail";
    
    rating.reviewText = choose(
        "The snake ate my child but I don't like him anyways.",
        "The snake EXPLODED!",
        "You tried, I guess.",
        "Made things worse somehow.",
        "At least you showed up...",
        "The snake won but it left eventually."
    );
    
    // Add to global rating system
    if(instance_exists(oRatingTracker)) {
        oRatingTracker.totalRatings++;
        oRatingTracker.totalStars += rating.stars;
    }
    
    oMan.state = BATTLE_STATE.END;
    alarm[0] = 180; // Wait before going back
}
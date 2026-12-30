
x = room_width / 2;
y = room_height / 2;
// Page data
currentPage = 0;
maxPages = 5;

// Array of background sprites
pageSprites = [sStartPage1, sStartPage2, sStartPage3, sStartPage4, sStartPage5];

// Array of text for each page
pageText = [
    "< START GAME >",
    "You are a professional rattlesnake collector. When people panic, you are the one they call.",
    "Your job is simple: track down unwanted rattlesnakes and remove them before someone gets hurt.",
    "Each mission sends you to a new location where danger is always waiting.",
    "Grab your gear, stay sharp, and prove you’re the best snake wrangler out there."
];

// Current sprite
currentSprite = pageSprites[0];
sprite_index = currentSprite;
image_speed = 1; // Play at normal speed

// Animation state
animationPlayed = false;
idleTimer = 0;
idleDelay = 12; // 0.2 seconds at 60fps (12 frames)
showLastFrame = true;

// Text display
displayText = "";
fullText = pageText[0];
textIndex = 0;
textSpeed = 2; // Characters per frame
textFinished = false;

// Text box position
textBoxX = room_width / 2;
textBoxY = room_height - 100;
textBoxWidth = room_width - 100;
textBoxHeight = 150;

// Input
canAdvance = false;
advanceDelay = 30; // Delay before allowing input


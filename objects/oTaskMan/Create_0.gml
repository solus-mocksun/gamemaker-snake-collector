
// Call timing
callTimer = 0;
callDelayMin = 180; // 3 seconds at 60fps
callDelayMax = 600; // 10 seconds
nextCallTime = irandom_range(callDelayMin, callDelayMax);

// Current call
hasActiveCall = false;
currentCallText = "";
currentCallLocation = "";

// Interface
interfaceX = room_width / 2;
interfaceY = room_height / 2;
interfaceWidth = 400;
interfaceHeight = 200;

// Button positions
// Button positions (RELATIVE to box center)
acceptButtonX = -80;  // Offset from center, not absolute position
acceptButtonY = 50;
rejectButtonX = 80;
rejectButtonY = 50;
buttonWidth = 60;
buttonHeight = 30;

// Call data arrays
callLocations = [
    "Downtown Plaza",
    "Old Farm House",
    "City Park",
    "Abandoned Warehouse",
    "Residential Area",
    "Shopping Mall",
    "Forest Trail",
    "School Playground"
];

callMessages = [
    "There's a rattlesnake here! Please help!",
    "I saw a huge snake in my yard!",
    "Emergency! Snake spotted near children!",
    "Can you remove this snake? I'm terrified!",
    "There's a snake blocking the entrance!",
    "Help! A rattlesnake is in my garage!"
];

// Marker colors
markerColors = [c_red, c_orange, c_yellow, c_purple, c_aqua, c_lime];

// Active markers
activeMarkers = ds_list_create();
/// @description Insert description here
// You can write your code in this editor

if(isActive && instance_exists(oCar)) {
    if(point_distance(x, y, oCar.x, oCar.y) < markerRadius) {
        isActive = false;
        global.currentMarker = id;
		
        show_debug_message("Reached destination!");
        room_goto(rmBattle);
    }
}
if(isActive && taskTimer > 0) {
    taskTimer--;
    
    if(taskTimer <= 0) {
        // Time's up! Task failed
        isActive = false;
        show_debug_message("Task expired: " + locationName);
    }
}

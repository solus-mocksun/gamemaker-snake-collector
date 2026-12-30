
// Spawn grass randomly across the map
var grassCount = 200; // Number of grass objects

for(var i = 0; i < grassCount; i++) {
    var grassX = random(room_width);
    var grassY = random(room_height);
    
    instance_create_layer(grassX, grassY, "Instances", oGrass);
}

show_debug_message("Spawned " + string(grassCount) + " grass objects");


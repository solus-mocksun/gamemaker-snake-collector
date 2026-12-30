
// Clear old energy
with(oEnergy) {
    instance_destroy();
}
ds_list_clear(energyList);

// Start rolling animation
isAnimating = true;
animationTimer = 0;
state = ENERGY_STATE.ROLLING;

// Create energy dice at center position
var amount = oMan.energyAmount;
var spacing = 70;
var startX = centerX - (amount - 1) * spacing / 2;

for(var i = 0; i < amount; i++) {
    var energy = instance_create_layer(startX + i * spacing, centerY, "Instances", oEnergy);
    energy.isAnimating = true;
    energy.finalX = startX + i * spacing;
    energy.finalY = centerY;
	energy.depth=-1;
    ds_list_add(energyList, energy);
}


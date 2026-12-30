
// Add this as a script or use it inline
// CheckEnergyCost(cost, type)
// Returns true if player has enough energy

function CheckEnergyCost(cost, type) {
    var count = 0;
    for(var i = 0; i < ds_list_size(energyList); i++) {
        var energy = energyList[| i];
        if(energy.energyType == type || energy.energyType == "white") {
            if(!energy.isUsed) count++;
        }
    }
    return (count >= cost);
}

//This script will contain global data of all the fishing rods in the game and associating attributes
//The fish in fishAllowed will have the difficulty of the corresponding index within fishDifficulty

global.fishingRod1 = {
	name: "Twig Rod",
	ref: Item.TwigRod,
	fishAllowed: [global.anchovy],
	sprite: spr_twigRod,
	fishDifficulty: [Difficulty.Medium]
}

global.fishingRod2 = {
	name: "Coral Caster",
	ref: Item.CoralCaster,
	fishAllowed: [global.anchovy ],
	sprite: spr_coralCaster,
	fishDifficulty: [Difficulty.Hard]
}

global.fishingRod3 = {
	name: "The Hooker",
	ref: Item.TheHooker,
	fishAllowed: [ ],
	sprite: spr_theHooker,
	fishDifficulty: [ ]
}

global.fishingRod4 = {
	name: "Trout Whisperer",
	ref: Item.TroutWhisperer,
	fishAllowed: [ ],
	fishDifficulty: [ ]
}

global.fishingRod5 = {
	name: "Big Bertha",
	ref: Item.BigBertha,
	fishAllowed: [ ],
	sprite: spr_bigBertha,
	fishDifficulty: [ ]
}

global.fishingRod6 = {
	name: "The Holy Rod",
	ref: Item.HolyRod,
	fishAllowed: [ ],
	sprite: spr_holyRod,
	fishDifficulty: [ ]
}

function updateFishRodData(currentRod){
	if (currentRod == undefined) return;
	for (var i = 0; i < array_length(currentRod.fishAllowed); i++){
		currentRod.fishAllowed[i].difficulty = currentRod.fishDifficulty[i];
	}
}
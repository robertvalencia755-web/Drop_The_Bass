//This script will contain global data of all the fishing rods in the game and associating attributes
//The fish in fishAllowed will have the difficulty of the corresponding index within fishDifficulty

global.fishingRod1 = {
	name: "Twig Rod",
	ref: Item.TwigRod,
	fishAllowed: [global.anchovy, global.goldfish],
	fishDifficulty: [Difficulty.Easy, Difficulty.Easy],
	sprite: spr_twigRod
}

global.fishingRod2 = {
	name: "Coral Caster",
	ref: Item.CoralCaster,
	fishAllowed: [global.anchovy, global.goldfish, global.guppy, global.mackeral],
	fishDifficulty: [Difficulty.Medium, Difficulty.Medium, Difficulty.Easy, Difficulty.Easy],
	sprite: spr_coralCaster
}

global.fishingRod3 = {
	name: "The Hooker",
	ref: Item.TheHooker,
	fishAllowed: [global.anchovy, global.goldfish, global.guppy, global.mackeral, global.catfish, global.angelfish],
	fishDifficulty: [Difficulty.Medium, Difficulty.Hard, Difficulty.Hard, Difficulty.Hard, Difficulty.Medium, Difficulty.Medium],
	sprite: spr_theHooker
}

global.fishingRod4 = {
	name: "Trout Whisperer",
	ref: Item.TroutWhisperer,
	fishAllowed: [global.anchovy, global.goldfish, global.guppy, global.mackeral, global.catfish, global.angelfish, global.pufferfish, global.seahorse, global.snapper],
	fishDifficulty: [Difficulty.Hard, Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Easy, Difficulty.Easy, Difficulty.Hard, Difficulty.Hard, Difficulty.Easy],
	sprite: spr_troutWhisperer
}

global.fishingRod5 = {
	name: "Big Bertha",
	ref: Item.BigBertha,
	fishAllowed: [global.anchovy, global.goldfish, global.guppy, global.mackeral, global.catfish, global.angelfish, global.pufferfish, global.seahorse, global.snapper, global.whale, global.swordfish],
	fishDifficulty: [Difficulty.Hard, Difficulty.Hard, Difficulty.Easy, Difficulty.Medium, Difficulty.Hard, Difficulty.Hard, Difficulty.Easy, Difficulty.Easy, Difficulty.Hard, Difficulty.Hard, Difficulty.Hard],
	sprite: spr_bigBertha
}

global.fishingRod6 = {
	name: "The Holy Rod",
	ref: Item.HolyRod,
	fishAllowed: [global.anchovy, global.goldfish, global.guppy, global.mackeral, global.catfish, global.angelfish, global.pufferfish, global.seahorse, global.snapper, global.whale, global.swordfish, global.blobfish],
	fishDifficulty: [Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Medium, Difficulty.Hard],
	sprite: spr_holyRod
}

function updateFishRodData(currentRod){
	if (currentRod == undefined) return;
	for (var i = 0; i < array_length(currentRod.fishAllowed); i++){
		currentRod.fishAllowed[i].difficulty = currentRod.fishDifficulty[i];
	}
}


global.RodObjRefs = [global.fishingRod1, global.fishingRod2, global.fishingRod3, global.fishingRod4, global.fishingRod5, global.fishingRod6];
global.RodEnumRefs = [Item.TwigRod, Item.CoralCaster, Item.TheHooker, Item.TroutWhisperer, Item.BigBertha, Item.HolyRod];
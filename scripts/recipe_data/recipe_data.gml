function setRecipeData(){
	global.recipe1 = {
		recipe: [
		"Anchovy","None","Anchovy",
		"None","Anchovy","None",
		"Anchovy","None","Anchovy"
		],
		reward: global.fishingRod1,
		rewardType: "ROD"
	}

	global.recipe2 = {
		recipe: [
		"Anchovy","Angelfish","Anchovy",
		"None","None","None",
		"None","None","None"
		],
		reward: global.fishingRod2,
		rewardType: "ROD"
	}


	global.recipe3 = {
		recipe: [
		"Catfish","None","Blobfish",
		"None","None","None",
		"Angelfish","Angelfish","Anchovy"
		],
		reward: global.fishingRod3,
		rewardType: "ROD"
	}

	global.recipe4 = {
		recipe: [
		"Guppy","Guppy","Mackeral",
		"Guppy","Goldfish","Mackeral",
		"Goldfish","Goldfish","Mackeral"
		],
		reward: global.fishingRod4,
		rewardType: "ROD"
	}


	global.recipe5 = {
		recipe: [
		"None","Seahorse","None",
		"Seahorse","Pufferfish","Seahorse",
		"Anchovy","Seahorse","Anchovy"
		],
		reward: global.fishingRod5,
		rewardType: "ROD"
	}


	global.recipe6 = {
		recipe: [
		"Snapper","Swordfish","Angelfish",
		"Catfish","Goldfish","Guppy",
		"Mackeral","Pufferfish","Seahorse"
		],
		reward: global.fishingRod6,
		rewardType: "ROD"
	}
	
	

	global.recipes = [global.recipe1, global.recipe2, global.recipe3, global.recipe4, global.recipe5, global.recipe6]
}
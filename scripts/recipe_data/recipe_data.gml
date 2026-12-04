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
	
	global.recipe7 = {
		recipe: [
		"None","None","None",
		"None","Anchovy","None",
		"None","None","None"
		],
		reward: global.fishingBait1,
		rewardType: "BAIT"
	}

	global.recipe8 = {
		recipe: [
		"None","None","None",
		"None","Guppy","None",
		"None","None","None"
		],
		reward: global.fishingBait2,
		rewardType: "BAIT"
	}

	global.recipe9 = {
		recipe: [
		"None","None","None",
		"None","Catfish","None",
		"None","None","None"
		],
		reward: global.fishingBait3,
		rewardType: "BAIT"
	}

	global.recipe10 = {
		recipe: [
		"None","None","None",
		"None","Pufferfish","None",
		"None","None","None"
		],
		reward: global.fishingBait4,
		rewardType: "BAIT"
	}

	global.recipe11 = {
		recipe: [
		"None","None","None",
		"None","Snapper","None",
		"None","None","None"
		],
		reward: global.fishingBait5,
		rewardType: "BAIT"
	}

	global.recipe12 = {
		recipe: [
		"None","None","None",
		"None","Swordfish","None",
		"None","None","None"
		],
		reward: global.fishingBait6,
		rewardType: "BAIT"
	}

	
	

	global.recipes = [global.recipe1, global.recipe2, global.recipe3, global.recipe4, global.recipe5, global.recipe6, 
					global.recipe7, global.recipe8, global.recipe9, global.recipe10, global.recipe11, global.recipe12]
}
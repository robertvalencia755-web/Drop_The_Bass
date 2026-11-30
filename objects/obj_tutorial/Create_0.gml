display_set_gui_size(1920, 1080);

fishCatch = { caught: 0, requirement: 2 };
tutorialRequirements = { npcRequirement: false, fishRequirement: false, craftRequirement: false };
tutorialComplete = false;
npcInstance = instance_find(obj_npc, 0);
_obj_player = instance_find(obj_player, 0);

// Tutorial Goals list for GUI display
requirementsList = [
	{ key: "npcRequirement", text: "Talk to Fish Stick" },
	{ key: "craftRequirement", text: "Craft your gear" },
	{ key: "fishRequirement", text: "Catch 2 Fish" }
];

//FISH CATCH REQUIREMENT FUNCTIONS
function fishCatchAdd(){
	fishCatch.caught++;
}
function fishCatchCheck(){
	if (!tutorialRequirements.fishRequirement){
		if (fishCatch.caught >= fishCatch.requirement){
			requirementComplete("fishRequirement");
		}
	}
}

//NPC TALK REQUIREMENT FUNCTIONS
function npcCheck(){
	if (!tutorialRequirements.npcRequirement){
		if (!instance_exists(npcInstance)){
			requirementComplete("npcRequirement");
		}
	}
}

//CRAFTING REQUIREMENT FUNCTIONS
function craftCheck(){
	if (!tutorialRequirements.craftRequirement){
		if (_obj_player == noone) _obj_player = instance_find(obj_player, 0);
		if (instance_exists(_obj_player)){
			var _rodCheck = _obj_player.equipment.currentRod != undefined;
			var _baitCheck = _obj_player.equipment.currentBait != undefined;
			if (_rodCheck && _baitCheck){
				requirementComplete("craftRequirement");
			}
		}
	}
}

//GENERAL TUTORIAL REQUIREMENT FUNCTIONS
function performAllChecks(){
	fishCatchCheck();
	npcCheck();
	craftCheck();
}

function requirementCheck(){
	var _keys = struct_get_names(tutorialRequirements);
	for (var i = 0; i < array_length(_keys); i++){
		if (tutorialRequirements[$ _keys[i]] == false){
			return
		}
	}
	tutorialComplete = true;
}

//String of requirement name
function requirementComplete(requirement){
	tutorialRequirements[$ requirement] = true;
}

function tutorialCompleted(){
	newTextBox("Seems like you are ready to venture off to the rest of the world");
	newTextBox("Ill take down the fences now. Good luck!");
	_obj_player.roomTransfer(Main_World);
}

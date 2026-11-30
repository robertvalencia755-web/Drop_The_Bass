if (tutorialComplete == true){
	if (_obj_player.playerState == PlayerState.Explore) tutorialCompleted();
} else {
	performAllChecks();
	requirementCheck();
}


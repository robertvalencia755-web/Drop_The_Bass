if (room == Main_World) {
	persistent = false;
	if (prevRoomTutorial) {
		changeState(PlayerState.Explore);
		prevRoomTutorial = false;
	} 
	if (prevRoomEnd) {
		changeState(PlayerState.Explore);
		prevRoomEnd = false;
		
	}
}
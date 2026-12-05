//Get data from bus
function downloadFromBus(){
	with(obj_Data_Bus){
		other.multiplier = multiplier;
		other.song = song;
		other.beatMap = song.maps[mapDiff];
		other.mapDiff = mapDiff;
		other.noteSpeed = song.noteSpeed[mapDiff];
		other.autoStop = autoStop;
		other.currentRoom = currentRoom;
	}

}

function calculateGoal(){
	var totalPoints = array_length(beatMap) * 5;
	switch (mapDiff) {
		case Difficulty.Easy:
			goal = floor(totalPoints * 0.95);
		
		case Difficulty.Medium:
			goal = floor(totalPoints * 0.75);
		
		case Difficulty.Hard:
			goal = floor(totalPoints * 0.50);
	}
}

function calculatePointFraction(_point, _goal){
	var _fraction = _point / _goal;
	
	if (_fraction < (1/5)){
		return 0;
	} else if (_fraction < (2/5)){
		return 1;
	} else if (_fraction < (3/5)){
		return 2;
	} else if (_fraction < (4/5)){
		return 3;
	} else if (_fraction < (5/5)){
		return 4;
	} else{
		return 5;
	}
}


function setTestInfo(){
	goal = 100;
	multiplier = 1.0;
	song = global.testSong;
	beatMap = song.maps[Difficulty.Easy]
	noteSpeed = song.noteSpeed[Difficulty.Easy]
}

//spawn the necessary notes
function updateSpawning(){
	while (beatmapIndex < array_length(beatMap) && songTime >= (beatMap[beatmapIndex] - travelTime)) {
		var _coord = calcSpawn();
		spawnNote(_coord[0], _coord[1]);
		beatmapIndex++;
	}
}

//finished game functions
function finishGame(_success){
	songState = RhythmState.Delay;
	audio_stop_sound(songInstance);
	with (obj_note) instance_destroy();
	obj_Data_Bus.rhythmUploadToBus(_success);
}

function addPoints(){
	points += 5;
}

function subPoints(){
	var check = points - 5;
	if (check < 0){
		points = -1;
	} else {
		points -= 5;
	}
}

function milli(seconds){
	return seconds * 1000;
}

function secs(milliseconds){
	return milliseconds / 1000;
}

function spawnNote(_x, _y){
	instance_create_layer(_x, _y, "Instances", obj_note);
}

function calcSpawn(){
	var _h = Spawn_Circumfrence.x;
	var _k = Spawn_Circumfrence.y;
	var _r = Spawn_Circumfrence.sprite_width / 2;
	var _angle = random(360);
	
	var _x = _h + lengthdir_x(_r, _angle);
	var _y = _k + lengthdir_y(_r, _angle);
	
	return [_x, _y];
}




enum RhythmState { PreStart, Playing, Delay, Fading, Completed };
points = 0;
beatmapIndex = 0;

goal = undefined;
multiplier = undefined;
song = undefined;
beatMap = undefined;
mapDiff = undefined;
noteSpeed = undefined;
autoStop = undefined;

downloadFromBus();
calculateGoal();

//The amount of time in seconds from the spawning circle to the player paddle, this provides travel compensation to keep things on beat
// [(Diameter1 - Diameter2) / (2 * speed)] / game_fps
travelTime = ((Spawn_Circumfrence.sprite_width - Beat_Circumfrence.sprite_width) / (2 * noteSpeed)) / game_get_speed(gamespeed_fps);
songState = RhythmState.PreStart;
songInstance = -1;
songTime = -travelTime;

delayTimer = 3.0;
fadeAlpha = 0.0;
fadeDuration = 1.0;
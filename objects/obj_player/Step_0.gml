switch (playerState){
	
	case PlayerState.Explore:
		reelSoundPlayed = false;
		
		if(window_get_cursor() == cr_none){
			window_set_cursor(cr_default);
		}
		
		//Player movement logic
		EightMovementControls(ord("D"), ord("A"), ord("W"), ord("S"));
		EightMovement(spr_playerRight, spr_playerUp, spr_playerLeft, spr_playerDown);
		
		//check for fishing key
		if (equipment.currentRod != undefined) checkFishing(fishingKey);
		
		break;
		
	case PlayerState.Fishing:
		castSoundPlayed = false;
		audio_stop_sound(snd_cast);
		if (!reelSoundPlayed)
		{
			audio_play_sound(snd_reelout, 0, false);
			reelSoundPlayed = true;
		}
		//check for fishing key
		checkFishing(fishingKey);
	
		//Do the fishing stuff
		if (currentFish != undefined){
			var songList = currentFish.songs;
			var song = songList[irandom(array_length(songList)-1)];
			var mapDiff = currentFish.difficulty;

			playerState = PlayerState.Rhythm;
			
			//Activate the transition animation and upload necessary data to DataBus
			obj_Data_Bus.playerUploadToBus(song, mapDiff, equipment.currentBait, inventory, room);
			instance_create_depth(x, y, -9999, obj_transition, { _room: Rhythm_Room});
			//window_set_cursor(cr_none);
		}
		
		break;
		
	case PlayerState.Casting:
		image_speed = 0;
				switch(direction) {
				case 0: sprite_index = spr_playerRightRod; break;
				case 90: sprite_index = spr_playerUpRod; break;
				case 180: sprite_index = spr_playerLeftRod; break;
				case 270: sprite_index = spr_playerDownRod; break;
		}
		if (!castSoundPlayed)
		{
			audio_play_sound(snd_cast, 0, false);
			castSoundPlayed = true;
		}
		checkFishing(fishingKey);
		break;
	
	case PlayerState.Rhythm:
		
		if (obj_Data_Bus.success != undefined){
			var success = obj_Data_Bus.success;
			if (success){
				//Show fish on screen saying successful catch
				instance_create_depth(x, y, -9999, obj_fishCatch, {fish: currentFish});
				addInventory(currentFish, 1);
				//TUTORIAL REQUIREMENT
				if (room == Tutorial_World) obj_tutorial.fishCatchAdd();
				if (currentFish == global.whale){
					gameCompletedSequence();
				}
			} else {
				//Show failure on screen
				instance_create_depth(x, y, -9999, obj_fishCatch, {fish: undefined});
			}
		
			//Reset all necessary variables
			obj_Data_Bus.reset();
			currentFish = undefined;
		}
		break;
		
	default:
		image_speed = 0;
		break;
	
}

//@arg responseScript
//this giant switch statement will hold every possible response in the game, test text in there right now
//can be changed as needed
function dialogueResponses(){
	switch(argument[0]){
		case 0: break
		// EXAMPLE: case 1: newTextBox("Fish world! I'm gna teach u how to fish",["3:Oh ok","0:um"]); break
		
		//Tutorial Fish-Stick conversation ============================================
		//["use the arrow keys to navigate the response menu",["1:Where am I?","6:How do I fish?"]]
		case 1: newTextBox("You are in Fish World! \n Here we catch fish, and sing along to the tune of the pond");
		case 2: newTextBox("You arent from around here are you?", 
							["3:Not really, can you help me out?"]); break;
		case 3: newTextBox("Well I specifically cant, but the Great Whale might!", 
							["4:The Great Whale?", "5:How do I see The Great Whale?"]); break;
		case 4: newTextBox("He's the strongest being of Fish World, I'm sure he would be able to help you out!", 
							["5:How do I meet this Great Whale?"]); break;
		case 5: newTextBox("He doesnt just show himself to anyone. \n You must prove yourself and become a pro-fisher of Fish World", 
							["6:How do I do that?"]); break
		case 6: newTextBox("Well first you need to get some gear. Heres a recipe to craft a basic fishing rod and bait. \n You can use these fish to craft it", 
							["7:Okay, whats next?"]); 
							//obj.player.addRecipe();
							obj_player.addInventory(global.anchovy, 6);
							obj_player.addToEquipment("RECIPE", global.recipe1); 
							obj_player.addToEquipment("RECIPE", global.recipe7); break;
		
		//THIS MAY CHANGE BASED ON HOW CRAFTING IS IMPLEMENTED
		case 7: newTextBox("Use 'ESCAPE' to open your inventory and access your crafting menu.");
		case 8: newTextBox("Then use your mouse to drag items from your inventory to the table. \n Make sure to put them in the order the recipe requires");
				newTextBox("Come back to me when you crafted your rod");
							with (obj_npc){
								instance_create_layer(x, y, layer, obj_npc, { text: ["use the arrow keys to navigate the response menu",["9:Where am I?","14:How do I fish?"]], npc_sprite: spr_npc});
								instance_destroy();
							}
							break;
		
		
		//TUTORIAL NPC DIALOGUE AFTER ORIGINAL TALK BUT NO ROD =================================================
		//["use the arrow keys to navigate the response menu",["9:Where am I?","14:How do I fish?"]]
		case 9: newTextBox("You are in Fish World! \n Here we catch fish, and sing along to the tune of the pond");
		case 10: newTextBox("You arent from around here are you?", 
							["11:Not really, can you help me out?"]); break;
		case 11: newTextBox("Well I specifically cant, but the Great Whale might!", 
							["12:The Great Whale?", "13:How do I see The Great Whale?"]); break;
		case 12: newTextBox("He's the strongest being of Fish World, I'm sure he would be able to help you out!", 
							["13:How do I meet this Great Whale?"]); break;
		case 13: newTextBox("He doesnt just show himself to anyone. \n You must prove yourself and become a pro-fisher of Fish World", 
							["14:How do I do that?"]); break
		case 14: newTextBox("Well first you need to get some gear. \n Use the materials I gave you to craft a fishing rod and bait first", 
							["0:Got it", "7:How do I do that again?"]);  break;
		
		
		//TUTORIAL NPC DIALOGE AFTER CRAFTING A FISHING ROD ======================================================
		//["now that you have a fishing rod and bait, go ahead and start casting! \n Try catching 2 fish",["19:Got it","15:How do I fish?"]]
		case 15: newTextBox("To fish, just hold 'F' to charge your fishing rod. Then let go to cast", 
							["7: Okay", "10:I understand, no need to explain more"]); break
		case 16: newTextBox("Fishing Bait also increases your chance to get a bite", 
							["8: Okay", "10:I understand, no need to explain more"]); break
		case 17: newTextBox("Before you catch the fish on your reel, you must move to the rhythm of the waves! \n ie. Do a little rhythm game", 
							["9: Okay", "10:I understand, no need to explain more"]); break
		case 18: newTextBox("To upgrade your gear, you must find recipes hidden around the world, and then craft it!", //CHANGE BASED ON HOW CRAFTING WILL WORK ==================
							["10:I understand"]); break
		case 19: newTextBox("Alright enough yapping then, go ahead and try catching 2 fish. \n Good Luck!"); break;
		
		//BUFFNUT
		case 20: newTextBox("I'm buff nut. I am so freaking buff."); break;
		default: break
		
				//spr_sunburnt10 BUFFNUT [recipe2]
		case 40: newTextBox("I'm buff nut. I am so freaking buff.");
		case 41: newTextBox("You don't want anything to do with this playa.");
		case 42: newTextBox("God I'm so shredded.");
		case 43: newTextBox("I don't need this anymore, take my bait recipe");
		obj_player.addToEquipment("RECIPE", global.recipe2); break;

		//spr_sunburnt11 Butterfly
		case 44: newTextBox("They call me Butterfly, you will never see my text /n you dirty hardboiled."); break;

		//spr_sunburnt12 Hug Man
		case 45: newTextBox("I would love a sweet hug from you."); break;

		//spr_sunburnt Meat Salad
		case 46: newTextBox("God I'm disguisting"); break;

		//spr_sunburnt2 Banana Bum
		case 47: newTextBox("It was all yellow."); break;

		//spr_sunburnt3 Zen Benji
		case 48: newTextBox("Im coolin brah."); break;

		//spr_sunburnt4 Real Crab
		case 49: newTextBox("shkakakaka shakkaak shakak /n shakaka shkaakaka"); break;

		//spr_sunburnt5 Young Worm [recipe3]
		case 50: newTextBox("Hey dude. Nice kicks.");
		case 51: newTextBox("Take this recipe, major good things coming your way.");
		obj_player.addToEquipment("RECIPE", global.recipe3); break;

		//spr_sunburnt6 Melting Fiend [recipe4]
		case 52: newTextBox("Everything hurts.");
		case 53: newTextBox("I haven't seen her in so long...");
		case 54: newTextBox("Take this recipe, it reminds me of her.");
		obj_player.addToEquipment("RECIPE", global.recipe4); break;

		//spr_sunburnt7 Friendly Dog [recipe5]
		case 55: newTextBox("BARK BARK BARK BARK BARK!");
		case 56: newTextBox("ARRROOO AROOOOOO, yo");
		case 57: newTextBox("My bad about dat yo. Take this recipe");
		obj_player.addToEquipment("RECIPE", global.recipe5); break;

		//spr_sunburnt8 Chill Cipher
		case 58: newTextBox("I'm sort of like that guy from gravity falls."); break;

		//spr_sunburnt9 Burnt Prophet [recipe6]
		case 59: newTextBox("You have come from a far away world.");
		case 60: newTextBox("You don't belong here.",
				   ["61: I am here to fish.", "61: I want the whale"]); break;
		case 61: newTextBox("I see. This will help you, its a recipe");
		case 62: newTextBox("It was passed down to me from the Sunmother.");
		case 63: newTextBox("It will help you, goodluck Chum.");
		obj_player.addToEquipment("RECIPE", global.recipe6); break;
		case 64: obj_player.addToEquipment("RECIPE", global.recipe7); break;
		case 65: obj_player.addToEquipment("RECIPE", global.recipe8); break;
		case 66: obj_player.addToEquipment("RECIPE", global.recipe9); break;
		case 67: obj_player.addToEquipment("RECIPE", global.recipe10); break;
		case 68: obj_player.addToEquipment("RECIPE", global.recipe11); break;
		case 69: obj_player.addToEquipment("RECIPE", global.recipe12); break;

	}
}
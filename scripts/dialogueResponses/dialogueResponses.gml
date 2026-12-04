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
							obj_player.addInventory(global.anchovy, 5);
							obj_player.addToEquipment("RECIPE", global.recipe1); break;
		
		//THIS MAY CHANGE BASED ON HOW CRAFTING IS IMPLEMENTED
		case 7: newTextBox("Use 'ESCAPE' to open your inventory and access your crafting menu.");
		case 8: newTextBox("Then use your mouse to drag items from your inventory to the table. \n Make sure to put them in the order the recipe requires");
				newTextBox("Come back to me when you crafted your rod");
							with (obj_npc){
								instance_create_layer(x, y, layer, obj_npc, { text: ["use the arrow keys to navigate the response menu",["9:Where am I?","14:How do I fish?"]]});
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
	}
}
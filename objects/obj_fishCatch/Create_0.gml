if (!variable_instance_exists(id, "display_time")) {
	display_time = 2.0;
}
if (!variable_instance_exists(id, "fade_time")) {
	fade_time = 0.5;
}

timer = display_time;
fade_timer = fade_time;
image_alpha = 1.0;

if (fish != undefined){
	sprite_index = fish.sprite;
	image_xscale = 1;
	image_yscale = 1;
} else {
	sprite_index = spr_failureWord;
}

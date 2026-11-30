var _dt = delta_time / 1000000;

if (timer > 0) {
	timer -= _dt;
} else if (fade_timer > 0) {
	fade_timer -= _dt;
	image_alpha = max(0, fade_timer / fade_time);
} else {
	instance_destroy();
}

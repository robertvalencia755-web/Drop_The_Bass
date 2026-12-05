draw_text(20, 20, "force: " + string(force));
draw_text(20, 60, "speed: " + string(speed));


var _frame = 0;
if (force >= 6) {
    _frame = 5;
} else if (force >= 5) {
   _frame = 4;
} else if (force >= 4) {
    _frame = 3; 
} else if (force >= 3){
    _frame = 2;
} else if (force >= 2){
	_frame = 1;	
} else{
	_frame = 0;	
}

draw_sprite(spr_rodPower, _frame, display_get_gui_width() - 100, 80);

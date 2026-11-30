// Tutorial Goals GUI
draw_set_font(fnt_dialogue);
draw_set_color(c_white);
draw_set_alpha(1.0);

var _start_x = 40;
var _start_y = 40;
var _title_scale = 3;
var _item_scale = 2.4;
var _spacing = 75;

// Draw Title: GOALS
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// Drop shadow for title
draw_set_color(c_black);
draw_text_transformed(_start_x + 2, _start_y + 2, "GOALS", _title_scale, _title_scale, 0);
draw_set_color(c_white);
draw_text_transformed(_start_x, _start_y, "GOALS", _title_scale, _title_scale, 0);

// Draw Requirements
var _first_item_y = _start_y + 102; // Center of first checkbox (top of box at Y = 70)
var _box_x = _start_x + 32;        // Center of checkbox (origin is 32, 32)
var _text_x = _start_x + 80;

draw_set_valign(fa_middle);

for (var i = 0; i < array_length(requirementsList); i++) {
	var _item_y = _first_item_y + (i * _spacing);
	var _is_complete = tutorialRequirements[$ requirementsList[i].key];
	
	// Draw Checkbox
	draw_sprite(spr_checkBox, 0, _box_x, _item_y);
	
	// If completed, draw checkmark on top of the checkbox
	if (_is_complete) {
		draw_sprite(spr_checkMark, 0, _box_x, _item_y);
	}
	
	// Draw Requirement Text with drop shadow
	draw_set_color(c_black);
	draw_text_transformed(_text_x + 2, _item_y + 2, requirementsList[i].text, _item_scale, _item_scale, 0);
	draw_set_color(c_white);
	draw_text_transformed(_text_x, _item_y, requirementsList[i].text, _item_scale, _item_scale, 0);
}

// Reset draw settings to standard defaults
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1.0);

bg_scale = lerp(bg_scale, base_scale, 0.05);

layer_background_xscale(bg_id, bg_scale);
layer_background_yscale(bg_id, bg_scale);

var _centerx = (room_width - (bg_w * bg_scale)) * 0.5;
var _centery = (room_height - (bg_h * bg_scale)) * 0.5;

layer_x(_lay_id, _centerx);
layer_y(_lay_id, _centery);

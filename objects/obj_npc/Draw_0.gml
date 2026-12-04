draw_self();

if (place_meeting(x, y, obj_player)) {
    draw_sprite(spr_circleIcon, 0, x, bbox_top - 10);
}


//spawnEndScreen
if (instance_exists(obj_player)) {
	obj_player.prevRoomEnd = true;
}
instance_create_depth(x, y, -9999, obj_transition, {_room: End_Room});
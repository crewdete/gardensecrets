if (move_timer > 0) {
	move_timer--;
	exit;
}

// Próximo passo do caminho. Se tiver algo na frente (até o player), espera.
if (array_length(walk_dirs) > 0) {
	var _dir = walk_dirs[0];
	look(_dir);
	var _x = x + round(lengthdir_x(TILE, _dir * 90));
	var _y = y + round(lengthdir_y(TILE, _dir * 90));
	if (tile_free(_x, _y) && !(obj_player.x == _x && obj_player.y == _y)) {
		x = _x;
		y = _y;
		move_timer = NPC_MOVE_TIME;
		array_delete(walk_dirs, 0, 1);
	}
} else if (walk_end != undefined) {
	var _end = walk_end;
	walk_end = undefined;
	_end();
}

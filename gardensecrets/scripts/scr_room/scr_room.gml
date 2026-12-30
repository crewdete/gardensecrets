// ============================================================
// AMBIENTES: chão livre e portas
// ============================================================

/// Dá pra pisar neste bloquinho? (porta não: ela é sólida)
function tile_free(_x, _y) {
	if (_x < 0 || _y < 0 || _x >= room_width || _y >= MAP_H) {
		return false;
	}
	if (door_at(_x, _y) != noone) {
		return false;
	}
	return collision_point(_x + TILE / 2, _y + TILE / 2, obj_solid, false, true) == noone;
}

/// Tem alguma coisa em cima deste chão? Aí o chão não aparece (nada se mistura).
function ground_covered(_x, _y) {
	return collision_point(_x + TILE / 2, _y + TILE / 2, [obj_solid, obj_door, obj_save, obj_player], false, true) != noone;
}

/// A porta que está neste bloquinho (noone se não tiver)
function door_at(_x, _y) {
	return collision_point(_x + TILE / 2, _y + TILE / 2, obj_door, false, true);
}

/// Está trocando de ambiente agora?
function room_changing() {
	return instance_exists(obj_game) && obj_game.came_from != noone;
}

/// Corte seco pra outra room
function room_change(_room) {
	if (room_changing() || !room_exists(_room)) {
		return;
	}
	obj_game.came_from = room;
	obj_game.came_facing = obj_player.facing;
	room_goto(_room);
}

/// Chegou por uma porta: põe o player do lado da porta que leva de volta
function door_arrive(_from, _facing) {
	with (obj_door) {
		if (target_room != _from) {
			continue;
		}
		// Primeiro tenta seguir na direção em que ele vinha andando
		var _dirs = [_facing, 3, 1, 0, 2];
		for (var i = 0; i < 5; i++) {
			var _d = _dirs[i];
			var _x = x + obj_player.dir_x[_d] * TILE;
			var _y = y + obj_player.dir_y[_d] * TILE;
			if (tile_free(_x, _y)) {
				obj_player.x = _x;
				obj_player.y = _y;
				obj_player.facing = _d;
				obj_player.move_timer = MOVE_TIME; // aparece na porta antes de dar o próximo passo
				obj_player.sprite_index = obj_player.dir_sprite[_d];
				return;
			}
		}
	}
}

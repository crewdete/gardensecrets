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

/// A saída da borda neste bloquinho, pro lado em que ele está andando (noone se não tiver).
/// Saída deitada só serve pra cima e pra baixo. Saída em pé, só pros lados.
function exit_at(_x, _y, _dir) {
	var _side = (_dir == 0 || _dir == 2);
	var _found = noone;
	with (obj_exit) {
		var _fits = (sprite_width == sprite_height) || (_side == (sprite_height > sprite_width));
		if (_fits && point_in_rectangle(_x + TILE / 2, _y + TILE / 2, x, y, x + sprite_width, y + sprite_height)) {
			_found = id;
		}
	}
	return _found;
}

/// Está trocando de ambiente agora?
function room_changing() {
	return instance_exists(obj_game) && obj_game.came_from != noone;
}

/// Corte seco pra outra room. _edge = saiu andando pela borda da tela (e não por uma porta)
function room_change(_room, _edge = false) {
	if (room_changing() || !room_exists(_room)) {
		return;
	}
	obj_game.came_from = room;
	obj_game.came_facing = obj_player.facing;
	obj_game.came_edge = _edge;
	obj_game.came_x = obj_player.x;
	obj_game.came_y = obj_player.y;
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

/// Chegou pela borda: aparece do outro lado, na mesma altura.
/// Se ali estiver ocupado, usa o bloquinho livre mais perto.
function edge_arrive(_facing, _x, _y) {
	var _side = (_facing == 0 || _facing == 2); // saiu pela direita ou pela esquerda
	var _count = _side ? MAP_H div TILE : room_width div TILE;
	if (_side) {
		_x = (_facing == 0) ? 0 : room_width - TILE;
	} else {
		_y = (_facing == 3) ? 0 : MAP_H - TILE;
	}
	for (var i = 0; i < _count; i++) {
		for (var s = -1; s <= 1; s += 2) {
			var _tx = _x + (_side ? 0 : i * s * TILE);
			var _ty = _y + (_side ? i * s * TILE : 0);
			if (tile_free(_tx, _ty)) {
				with (obj_player) {
					x = _tx;
					y = _ty;
					facing = _facing;
					sprite_index = dir_sprite[_facing];
					move_timer = MOVE_TIME;
				}
				return;
			}
		}
	}
}

/// Este bloquinho fica escondido atrás da copa de alguma árvore?
function under_tree(_x, _y) {
	with (obj_tree) {
		if (_x + TILE > x && _x < x + sprite_width && _y + TILE > y && _y < bbox_top) {
			return true;
		}
	}
	return false;
}

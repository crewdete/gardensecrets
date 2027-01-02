// ============================================================
// SAVE: 1 por dia, no meio do dia
// ============================================================

#macro SAVE_FILE "save.json"

/// Coloca o save perto do player, num lugar sorteado dentro de um raio de SAVE_DISTANCE
/// bloquinhos (contados andando). Sempre em chão livre onde dá pra chegar, e nunca na
/// borda da tela nem escondido atrás de uma árvore.
function save_spawn() {
	if (!instance_exists(obj_player) || instance_exists(obj_save)) {
		return;
	}
	var _start = [obj_player.x, obj_player.y];
	var _seen = {};
	_seen[$ string(_start)] = true;

	// Anda pelo chão livre a partir do player, 1 bloquinho de cada vez
	var _ring = [_start];
	var _spots = [];
	repeat (SAVE_DISTANCE) {
		var _next = [];
		for (var i = 0; i < array_length(_ring); i++) {
			for (var k = 0; k < 4; k++) {
				var _x = _ring[i][0] + obj_player.dir_x[k] * TILE;
				var _y = _ring[i][1] + obj_player.dir_y[k] * TILE;
				var _key = string([_x, _y]);
				if (_seen[$ _key] != undefined || !tile_free(_x, _y)) {
					continue;
				}
				_seen[$ _key] = true;
				array_push(_next, [_x, _y]);
				var _edge = (_x == 0 || _y == 0 || _x == room_width - TILE || _y == MAP_H - TILE);
				if (!_edge && !under_tree(_x, _y)) {
					array_push(_spots, [_x, _y]);
				}
			}
		}
		_ring = _next;
	}

	if (array_length(_spots) > 0) {
		var _spot = _spots[irandom(array_length(_spots) - 1)];
		instance_create_depth(_spot[0], _spot[1], 10, obj_save);
	}
}

/// Grava o jogo
function save_write() {
	var _data = {
		hp: global.hp,
		hp_max: global.hp_max,
		items: global.items,
		item_selected: global.item_selected,
		sticks: global.sticks,
		show_sticks: global.show_sticks,
		day: global.day,
		day_progress: global.day_progress,
		story: global.story,
		room_name: room_get_name(room),
		px: obj_player.x,
		py: obj_player.y,
		facing: obj_player.facing,
	};
	var _file = file_text_open_write(SAVE_FILE);
	file_text_write_string(_file, json_stringify(_data));
	file_text_close(_file);
}

/// Volta pro último save. Devolve false se não tiver nenhum.
function save_load() {
	if (!file_exists(SAVE_FILE)) {
		return false;
	}
	var _file = file_text_open_read(SAVE_FILE);
	var _data = json_parse(file_text_read_string(_file));
	file_text_close(_file);

	var _room = asset_get_index(_data.room_name);
	if (!room_exists(_room)) {
		return false;
	}

	global.hp = _data.hp;
	global.hp_max = _data.hp_max;
	global.items = _data.items;
	global.item_selected = _data.item_selected;
	global.sticks = _data.sticks;
	global.show_sticks = _data.show_sticks;
	global.day = _data.day;
	global.day_progress = _data.day_progress;
	global.story = _data[$ "story"] ?? {};
	global.cutscene = false;
	global.save_used = true;
	global.save_waiting = false;
	global.start_position = { px: _data.px, py: _data.py, facing: _data.facing };
	room_goto(_room);
	return true;
}

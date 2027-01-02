// ============================================================
// SAVE: 1 por dia, no meio do dia
// ============================================================

#macro SAVE_FILE "save.json"

/// Coloca o save perto do player, num chão livre onde dê pra chegar.
/// Tenta a SAVE_DISTANCE bloquinhos (3). Se não couber, 2, depois 1.
/// Num canto apertado onde nada disso serve, procura mais longe: 4, 5, 6, 7.
function save_spawn() {
	if (!instance_exists(obj_player) || instance_exists(obj_save)) {
		return;
	}
	var _cols = room_width div TILE;
	var _start = [obj_player.x div TILE, obj_player.y div TILE];
	var _seen = {};
	variable_struct_set(_seen, string(_start[1] * _cols + _start[0]), true);

	// Anda pelo chão livre a partir do player, 1 bloquinho de cada vez
	var _rings = [[_start]];
	var _far = SAVE_DISTANCE + 4;
	for (var d = 1; d <= _far; d++) {
		var _ring = [];
		var _last = _rings[d - 1];
		for (var i = 0; i < array_length(_last); i++) {
			for (var k = 0; k < 4; k++) {
				var _cx = _last[i][0] + lengthdir_x(1, k * 90);
				var _cy = _last[i][1] + lengthdir_y(1, k * 90);
				_cx = round(_cx);
				_cy = round(_cy);
				var _key = string(_cy * _cols + _cx);
				if (!variable_struct_exists(_seen, _key) && tile_free(_cx * TILE, _cy * TILE)) {
					variable_struct_set(_seen, _key, true);
					array_push(_ring, [_cx, _cy]);
				}
			}
		}
		array_push(_rings, _ring);
	}

	for (var i = 1; i <= _far; i++) {
		var d = (i <= SAVE_DISTANCE) ? SAVE_DISTANCE + 1 - i : i; // 3, 2, 1, 4, 5, 6, 7
		// Atrás de uma árvore não: ninguém ia ver. Nos bloquinhos da borda da tela também não
		var _spots = array_filter(_rings[d], function(_s) {
			var _edge = (_s[0] == 0 || _s[1] == 0 || _s[0] == room_width div TILE - 1 || _s[1] == MAP_H div TILE - 1);
			return !_edge && !under_tree(_s[0] * TILE, _s[1] * TILE);
		});
		var _n = array_length(_spots);
		if (_n > 0) {
			var _spot = _spots[irandom(_n - 1)];
			instance_create_depth(_spot[0] * TILE, _spot[1] * TILE, 10, obj_save);
			return;
		}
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

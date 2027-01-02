
// ---- ROBO ----
T_games = 1; if (!T_FULL) { story_set("mom_day1"); story_set("arrival"); }
T_rooms = [rm_front, rm_house, rm_garden, rm_treehouse_yard];
T_st = 0; T_ri = 0; T_n = 0; T_c = undefined; T_cases = 0; T_bad = 0; T_log = ""; T_tr = {}; T_hold = 0; T_f = 0; T_prev = undefined; T_changes = 0; T_talks = {}; T_same = 0; T_saves = 0; T_loads = 0; T_pend = undefined; T_dlg = 0; T_steps = 0; T_vis = {}; T_seen = {};
T_fail = function(_t) {
	T_bad++;
	var _k = string_copy(_t, 1, 60);
	T_seen[$ _k] = (T_seen[$ _k] ?? 0) + 1;
	if (T_seen[$ _k] <= 3 && string_length(T_log) < 6000) T_log += "ERRO " + _t + "\n";
}
T_nm = ["direita", "cima", "esquerda", "baixo"];
// confere uma troca de tela: saiu de _c (room,x,y,d) e chegou agora
T_check = function(_c, _what) {
	var _p = obj_player; var _to = room_get_name(room); var _fr = room_get_name(_c.r);
	T_tr[$ _fr + " -" + T_nm[_c.d] + (_c.e ? " (borda)" : " (porta)") + "-> " + _to] = (T_tr[$ _fr + " -" + T_nm[_c.d] + (_c.e ? " (borda)" : " (porta)") + "-> " + _to] ?? 0) + 1;
	var _s = _what + " " + _fr + " " + string(_c.x) + "," + string(_c.y) + " " + T_nm[_c.d] + " -> " + _to + " " + string(_p.x) + "," + string(_p.y);
	if (_c.e) {
		var _ok = (_c.d == 0 && _c.x == 228 && _p.x == 0 && _p.y == _c.y) || (_c.d == 2 && _c.x == 0 && _p.x == 228 && _p.y == _c.y) || (_c.d == 1 && _c.y == 0 && _p.y == 108 && _p.x == _c.x) || (_c.d == 3 && _c.y == 108 && _p.y == 0 && _p.x == _c.x);
		if (!_ok) T_fail("BORDA " + _s);
		if ((_fr == "rm_garden" && (_c.d != 1 || _to != "rm_treehouse_yard")) || (_fr == "rm_treehouse_yard" && (_c.d != 3 || _to != "rm_garden")) || _fr == "rm_front" || _fr == "rm_house") T_fail("SAIDA ERRADA " + _s);
	} else {
		var _near = false;
		with (obj_door) { if (target_room == _c.r && abs(x - _p.x) + abs(y - _p.y) == TILE) _near = true; }
		if (!_near) T_fail("PORTA " + _s);
	}
	if (_p.facing != _c.d) T_fail("OLHAR " + _s);
	if (!tile_free(_p.x, _p.y)) T_fail("DENTRO DE ALGO " + _s);
}

route = function(_tx, _ty) {
	var _q = [[_tx, _ty]]; var _seen = {}; _seen[$ string(_tx) + "," + string(_ty)] = 1;
	for (var i = 0; i < array_length(_q); i++) {
		for (var k = 0; k < 4; k++) {
			var _x = _q[i][0] - obj_player.dir_x[k] * TILE; var _y = _q[i][1] - obj_player.dir_y[k] * TILE;
			if (_x == obj_player.x && _y == obj_player.y) return k;
			var _s = string(_x) + "," + string(_y);
			if (_seen[$ _s] == undefined && tile_free(_x, _y)) { _seen[$ _s] = 1; array_push(_q, [_x, _y]); }
		}
	}
	return -1;
}
T_goal = undefined;
T_hold1 = function(_d) { for (var i = 0; i < 4; i++) { var _k = obj_player.dir_key[i]; var _w = (i == _d); if (_w && !global.tk_h[_k]) global.tk_p[_k] = true; global.tk_h[_k] = _w; } }
T_pick = function() {
	var _o = choose(obj_door, obj_door, obj_npc, obj_exit, obj_save); if (!instance_exists(_o)) return undefined;
	var _i = instance_find(_o, irandom(instance_number(_o) - 1));
	var _cx = _i.x + 12 * irandom(max(1, _i.sprite_width div 12) - 1); var _cy = _i.y + 12 * irandom(max(1, _i.sprite_height div 12) - 1);
	var _d = irandom(3); if (_o == obj_exit) _d = choose(1, 3, irandom(3));
	var _x = _cx - ((_o == obj_exit) ? 0 : obj_player.dir_x[_d] * 12); var _y = _cy - ((_o == obj_exit) ? 0 : obj_player.dir_y[_d] * 12);
	if (!tile_free(_x, _y) || ((_x != obj_player.x || _y != obj_player.y) && route(_x, _y) == -1)) return undefined;
	return { r: room, x: _x, y: _y, d: _d, n: 0 };
}
T_edge = 0;
T_exits = 0;
T_sv = 0;

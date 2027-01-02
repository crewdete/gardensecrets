
// ---- ROBO ----
global.tk_p = array_create(256, false);
if (room_changing() || !instance_exists(obj_player)) {
	// espera a troca
} else if (T_st == 0 && T_FULL) { game_set_speed(9999, gamespeed_fps); T_st = 10; }
else if (T_st == 0) {
	game_set_speed(9999, gamespeed_fps);
	if (T_ri >= 4) { T_st = 10; T_log += "casos: " + string(T_cases) + "\n"; room_goto(rm_garden); }
	else { T_n = 0; T_st = 1; if (room != T_rooms[T_ri]) room_goto(T_rooms[T_ri]); }
} else if (T_st == 1) {
	if (room == T_rooms[T_ri]) {
		if (T_n == 0) with (obj_exit) { for (var _a = x; _a < x + sprite_width; _a += 12) for (var _b = y; _b < y + sprite_height; _b += 12) { if (!tile_free(_a, _b)) other.T_fail("SAIDA TAMPADA " + room_get_name(room) + " " + string(_a) + "," + string(_b)); else if (under_tree(_a, _b)) other.T_fail("SAIDA ESCONDIDA " + room_get_name(room) + " " + string(_a) + "," + string(_b)); else other.T_exits++; } }
		while (T_n < 800) {
			var _t = T_n div 4; var _d = T_n mod 4; T_n++;
			var _x = (_t mod 20) * 12; var _y = (_t div 20) * 12;
			if (!tile_free(_x, _y)) continue;
			if (room == rm_house && (_x < 48 || _x > 168 || _y < 24 || _y > 84)) continue; // fora da casa: nao da pra chegar
			T_cases++;
			var _p = obj_player; _p.x = _x; _p.y = _y;
			if (_d == 0 && !(room == rm_front && _y < 24)) repeat (12) { instance_destroy(obj_save); save_spawn(); T_sv++; if (!instance_exists(obj_save)) { T_fail("SEM SAVE " + room_get_name(room) + " " + string(_x) + "," + string(_y)); break; } var _s = obj_save; if (_s.x == 0 || _s.y == 0 || _s.x == 228 || _s.y == 108) T_fail("SAVE NA BORDA " + room_get_name(room) + " " + string(_s.x) + "," + string(_s.y)); if (under_tree(_s.x, _s.y)) T_fail("SAVE ESCONDIDO"); instance_destroy(_s); } _p.move_timer = 0; _p.hold_dir = -1; _p.next_dir = -1;
			var _nx = _x + _p.dir_x[_d] * 12; var _ny = _y + _p.dir_y[_d] * 12; var _free = tile_free(_nx, _ny);
			_p.walk(_d);
			// conversa: aperta espaco virado pra ca
			if (!room_changing()) {
				if (_free ? (_p.x != _nx || _p.y != _ny) : (_p.x != _x || _p.y != _y)) T_fail("PASSO " + room_get_name(room) + " " + string(_x) + "," + string(_y) + " " + T_nm[_d]);
				if (!_free) {
					var _f = collision_point(_nx + 6, _ny + 6, obj_npc, false, true);
					if (_f != noone) { var _k = object_get_name(_f.object_index) + " em " + room_get_name(room) + " de " + string(_x) + "," + string(_y) + " olhando " + T_nm[_d] + (under_tree(_x, _y) ? " ESCONDIDO" : ""); T_talks[$ _k] = 1; }
				}
				instance_destroy(obj_dialogue);
			} else { T_c = { r: room, x: _x, y: _y, d: _d, e: came_edge }; T_st = 2; break; }
		}
		if (T_st == 1 && T_n >= 800) { T_ri++; T_st = 0; }
	}
} else if (T_st == 2) {
	T_check(T_c, "ida");
	obj_player.move_timer = 0; obj_player.walk((T_c.d + 2) mod 4);
	if (!room_changing()) { T_fail("SEM VOLTA " + room_get_name(T_c.r) + " " + string(T_c.x) + "," + string(T_c.y) + " " + T_nm[T_c.d] + " chegou " + string(obj_player.x) + "," + string(obj_player.y)); T_st = 1; room_goto(T_c.r); } else T_st = 3;
} else if (T_st == 3) {
	if (room != T_c.r || obj_player.x != T_c.x || obj_player.y != T_c.y) T_fail("VOLTOU EM OUTRO LUGAR " + room_get_name(T_c.r) + " " + string(T_c.x) + "," + string(T_c.y) + " voltou " + room_get_name(room) + " " + string(obj_player.x) + "," + string(obj_player.y));
	T_st = 1; if (room != T_c.r) room_goto(T_c.r);
} else if (T_st == 10) {
	// JOGANDO SOZINHO, segurando teclas
	T_f++; var _p = obj_player; if (instance_exists(obj_save) && (obj_save.x == 0 || obj_save.y == 0 || obj_save.x == 228 || obj_save.y == 108)) T_fail("SAVE NA BORDA jogando");
	if (T_FULL && T_f mod 12000 == 0) { state_new(); T_games++; T_prev = undefined; instance_destroy(obj_dialogue); instance_destroy(obj_save); room_goto(rm_front); exit; }
	if (global.cutscene && T_prev != undefined && T_prev.r == room && (_p.x != T_prev.x || _p.y != T_prev.y)) T_fail("ANDOU NA CENA");
	if (room == rm_garden && !story_done("mom_day1")) T_fail("PASSOU DA PORTA TRANCADA");
	if (instance_exists(obj_dialogue) && under_tree(_p.x, _p.y) && obj_dialogue.pages[0].rows[0] != "Game saved.") T_fail("CONVERSOU ESCONDIDO " + _rn); var _rn = room_get_name(room);
	T_vis[$ _rn + string(_p.x) + "," + string(_p.y)] = 1;
	if (_p.x mod 12 != 0 || _p.y mod 12 != 0) T_fail("FORA DO BLOQUINHO " + _rn);
	if (!tile_free(_p.x, _p.y)) T_fail("EM CIMA DE ALGO " + _rn + " " + string(_p.x) + "," + string(_p.y));
	if (_p.sprite_index != _p.dir_sprite[_p.facing]) T_fail("SPRITE ERRADO " + _rn);
	if (T_prev != undefined) {
		if (T_prev.load) { if (_rn != T_prev.srn) { var _edge = came_x == T_prev.sx && came_y == T_prev.sy; T_edge += _edge; if (!_edge) T_fail("SAVE TELA ERRADA " + _rn); } else if (abs(_p.x - T_prev.sx) + abs(_p.y - T_prev.sy) > 12) T_fail("SAVE VOLTOU ERRADO " + _rn + " " + string(_p.x) + "," + string(_p.y)); T_loads++; }
		else if (T_prev.r != room) { T_changes++; T_check({ r: T_prev.r, x: came_x, y: came_y, d: came_facing, e: came_edge }, "jogando"); if (abs(came_x - T_prev.x) + abs(came_y - T_prev.y) > 12) T_fail("PULOU ANTES DE SAIR"); if (global.tk_h[_p.dir_key[came_facing]] && _p.hold_dir != came_facing) T_fail("MUDOU DE TECLA AO TROCAR"); }
		else { var _dx = _p.x - T_prev.x; var _dy = _p.y - T_prev.y; if (_dx != 0 || _dy != 0) { T_steps++; if (_dx != _p.dir_x[_p.facing] * 12 || _dy != _p.dir_y[_p.facing] * 12) T_fail("TELETRANSPORTE " + _rn + " " + string(T_prev.x) + "," + string(T_prev.y) + " -> " + string(_p.x) + "," + string(_p.y)); if (T_prev.dlg && instance_exists(obj_dialogue)) T_fail("ANDOU CONVERSANDO"); } }
	}
	var _load = false; var _sx = 0; var _sy = 0; var _srn = "";
	if (instance_exists(obj_dialogue)) {
		T_dlg++; if (T_dlg > 4000) { T_fail("CONVERSA PRESA"); instance_destroy(obj_dialogue); }
		if (irandom(3) == 0) global.tk_p[vk_space] = true;
		if (irandom(6) == 0) { var _k = _p.dir_key[irandom(3)]; global.tk_h[_k] = !global.tk_h[_k]; global.tk_p[_k] = global.tk_h[_k]; }
	} else {
		T_dlg = 0;
		if (T_goal != undefined && (T_goal.r != room || T_goal.n > 900)) T_goal = undefined;
		if (T_goal == undefined && irandom(60) == 0) T_goal = T_pick();
		if (T_goal != undefined) {
			T_goal.n++;
			if (_p.move_timer <= 1) {
				if (_p.x == T_goal.x && _p.y == T_goal.y) { T_hold1(T_goal.d); if (_p.facing == T_goal.d) { global.tk_p[vk_space] = true; T_goal = undefined; T_hold = 3; } }
				else { var _dd = route(T_goal.x, T_goal.y); if (_dd == -1) T_goal = undefined; else T_hold1(_dd); }
			}
		} else if (T_hold-- <= 0) {
			T_hold = choose(1, 3, irandom(30), irandom(120), irandom(400));
			var _keep = irandom(2);
			for (var i = 0; i < 4; i++) { var _k = _p.dir_key[i]; var _w = (_keep == 0) ? global.tk_h[_k] : false; global.tk_h[_k] = _w; }
			repeat (choose(0, 1, 1, 1, 2)) { var _k = _p.dir_key[irandom(3)]; if (!global.tk_h[_k]) { global.tk_h[_k] = true; global.tk_p[_k] = true; } }
		}
		if (irandom(25) == 0) global.tk_p[vk_space] = true;
		if (irandom(900) == 0) { if (global.day_progress >= 1) day_next(); else day_advance(1 / CLOCK_STEPS); }
		if (irandom(6000) == 0 && file_exists(SAVE_FILE)) { var _ff = file_text_open_read(SAVE_FILE); var _j = json_parse(file_text_read_string(_ff)); file_text_close(_ff); _sx = _j.px; _sy = _j.py; _srn = _j.room_name; _load = save_load(); }
	}
	T_prev = { r: room, x: _p.x, y: _p.y, dlg: instance_exists(obj_dialogue), load: _load, sx: _sx, sy: _sy, srn: _srn };
	if (T_f >= T_MAX) {
		var _o = T_log + "bloquinhos de saida livres: " + string(T_exits) + " jogos novos: " + string(T_games) + " quadros jogados: " + string(T_f) + " passos: " + string(T_steps) + " trocas de tela: " + string(T_changes) + " carregou na borda e ja saiu: " + string(T_edge) + " saves carregados: " + string(T_loads) + "\n";
		var _a = variable_struct_get_names(T_tr); array_sort(_a, true); for (var i = 0; i < array_length(_a); i++) _o += "  " + _a[i] + ": " + string(T_tr[$ _a[i]]) + "\n";
		_a = variable_struct_get_names(T_talks); array_sort(_a, true); for (var i = 0; i < array_length(_a); i++) _o += "  FALA " + _a[i] + "\n";
		_o += "saves criados no teste: " + string(T_sv) + "\nERROS: " + string(T_bad); var _f = file_text_open_write("p2.txt"); file_text_write_string(_f, _o); file_text_close(_f); game_end();
	}
}

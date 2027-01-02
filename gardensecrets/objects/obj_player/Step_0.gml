if (move_timer > 0) {
	move_timer--;
}

// Trocando de ambiente, ele espera
if (room_changing()) {
	exit;
}

// Conversando, ele fica parado até o último balão fechar. Em cena, também
if (instance_exists(obj_dialogue) || global.cutscene) {
	hold_dir = -1;
	next_dir = -1;
	exit;
}

// Tecla apertada agora: a última apertada manda
for (var i = 0; i < 4; i++) {
	if (keyboard_check_pressed(dir_key[i])) {
		hold_dir = i;
		next_dir = i;
	}
}

// Soltou a tecla atual: continua com outra que ainda esteja segurando
if (hold_dir != -1 && !keyboard_check(dir_key[hold_dir])) {
	hold_dir = -1;
	for (var i = 0; i < 4; i++) {
		if (keyboard_check(dir_key[i])) {
			hold_dir = i;
		}
	}
}

// Só anda de novo quando o passo acaba: não dá pra parar no meio
if (move_timer == 0) {
	var _dir = (next_dir != -1) ? next_dir : hold_dir;
	next_dir = -1;
	if (_dir != -1) {
		walk(_dir);
	}
}

// Espaço: conversa com quem estiver na frente (escondido atrás de uma árvore, não)
if (move_timer == 0 && !room_changing() && keyboard_check_pressed(vk_space)) {
	var _front = collision_point(x + dir_x[facing] * TILE + TILE / 2, y + dir_y[facing] * TILE + TILE / 2, obj_npc, false, true);
	if (_front != noone && !under_tree(x, y)) {
		_front.look_at_player();
		_front.talk();
	}
}

// Garante que o objeto da janela e do painel existe
if (!instance_exists(obj_game)) {
	instance_create_depth(0, 0, -10000, obj_game);
}

// Direções: 0 = direita, 1 = cima, 2 = esquerda, 3 = baixo
dir_x = [1, 0, -1, 0];
dir_y = [0, -1, 0, 1];
dir_key = [ord("D"), ord("W"), ord("A"), ord("S")];
dir_sprite = [spr_player_right, spr_player_up, spr_player_left, spr_player_down];

facing = 3;       // pra onde está olhando
hold_dir = -1;    // tecla que está segurando (-1 = nenhuma)
next_dir = -1;    // tecla apertada no meio de um passo: fica guardada
move_timer = 0;   // quanto falta pro passo acabar

// Veio de um save?
if (global.start_position != undefined) {
	x = global.start_position.px;
	y = global.start_position.py;
	facing = global.start_position.facing;
	global.start_position = undefined;
}

// Encaixa no bloquinho, caso tenha sido colocado torto na room
x = round(x / TILE) * TILE;
y = round(y / TILE) * TILE;
sprite_index = dir_sprite[facing];

// Entrou segurando uma tecla: continua andando
for (var i = 0; i < 4; i++) {
	if (keyboard_check(dir_key[i])) {
		hold_dir = i;
	}
}
// Segurando duas teclas: vale a que ele estava usando pra trocar de tela
if (room_changing() && keyboard_check(dir_key[obj_game.came_facing])) {
	hold_dir = obj_game.came_facing;
}

// Vira pra direção e anda 1 bloquinho, se der.
// Porta é sólida: ele fica do lado de fora, e empurrar ela troca de ambiente.
walk = function(_dir) {
	facing = _dir;
	sprite_index = dir_sprite[_dir];

	var _x = x + dir_x[_dir] * TILE;
	var _y = y + dir_y[_dir] * TILE;
	var _door = door_at(_x, _y);
	// Saindo pela borda da tela: só passa onde tem um obj_exit virado pra esse lado
	if (_x < 0 || _y < 0 || _x >= room_width || _y >= MAP_H) {
		var _exit = exit_at(x, y, _dir);
		if (_exit != noone) {
			room_change(_exit.target_room, true);
		}
		return;
	}
	if (_door != noone) {
		_door.push();
	} else if (tile_free(_x, _y)) {
		x = _x;
		y = _y;
		move_timer = MOVE_TIME;
	}
}

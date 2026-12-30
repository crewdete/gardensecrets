// ============================================================
// DESENHO DA INTERFACE: letras, molduras e retângulos
// ============================================================

/// Retângulo cheio, a partir do canto de cima e da esquerda
function draw_box(_x, _y, _w, _h, _color) {
	draw_set_colour(_color);
	draw_rectangle(_x, _y, _x + _w - 1, _y + _h - 1, false);
	draw_set_colour(c_white);
}

/// Retângulo com os cantos cortados. _cut = pixels que somem em cada linha, de fora pra dentro
function draw_box_round(_x, _y, _w, _h, _cut, _color) {
	var _n = array_length(_cut);
	for (var i = 0; i < _n; i++) {
		draw_box(_x + _cut[i], _y + i, _w - _cut[i] * 2, 1, _color);
		draw_box(_x + _cut[i], _y + _h - 1 - i, _w - _cut[i] * 2, 1, _color);
	}
	draw_box(_x, _y + _n, _w, _h - _n * 2, _color);
}

/// Moldura das falas: linha clara, faixa escura com risquinhos, e o fundo
function draw_frame(_x, _y, _w, _h, _fill) {
	draw_box_round(_x, _y, _w, _h, [2, 1], COLOR_LIGHT);
	draw_box_round(_x + 1, _y + 1, _w - 2, _h - 2, [1], COLOR_DARK);
	draw_box_round(_x + 3, _y + 3, _w - 6, _h - 6, [1], _fill);

	for (var i = 6; i < _w - 6; i += 6) {
		draw_box(_x + i, _y + 1, 1, 1, COLOR_LIGHT);
		draw_box(_x + i + 1, _y + 2, 1, 1, COLOR_LIGHT);
		draw_box(_x + i + 1, _y + _h - 3, 1, 1, COLOR_LIGHT);
		draw_box(_x + i, _y + _h - 2, 1, 1, COLOR_LIGHT);
	}
	for (var i = 6; i < _h - 6; i += 6) {
		draw_box(_x + 1, _y + i, 1, 1, COLOR_LIGHT);
		draw_box(_x + 2, _y + i + 1, 1, 1, COLOR_LIGHT);
		draw_box(_x + _w - 3, _y + i + 1, 1, 1, COLOR_LIGHT);
		draw_box(_x + _w - 2, _y + i, 1, 1, COLOR_LIGHT);
	}
}

/// Escreve com as letras do sprite spr_font (cada letra ocupa 8x8)
function draw_letters(_x, _y, _text, _color) {
	for (var i = 1; i <= string_length(_text); i++) {
		var _c = ord(string_char_at(_text, i)) - 32;
		if (_c < 0 || _c > 95) {
			_c = ord("?") - 32;
		}
		draw_sprite_part_ext(spr_font, 0, (_c mod 16) * 8, (_c div 16) * 8, 8, 8, _x + (i - 1) * 8, _y, 1, 1, _color, 1);
	}
}

/// Desenha um sprite inteiro em uma cor só (pro item do espaço aceso no painel)
function draw_sprite_flat(_sprite, _frame, _x, _y, _color) {
	gpu_set_fog(true, _color, 0, 0);
	draw_sprite(_sprite, _frame, _x, _y);
	gpu_set_fog(false, c_black, 0, 0);
}

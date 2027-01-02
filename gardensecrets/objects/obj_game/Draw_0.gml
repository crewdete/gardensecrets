// Setinha em cima de quem tem assunto novo. O fundo some só atrás dela
if (!instance_exists(obj_dialogue) && !global.cutscene) {
	var _bob = (timer div ARROW_TIME) mod 2;
	with (obj_npc) {
		if (has_news()) {
			var _tx = x + arrow_x - sprite_get_width(spr_talk) div 2;
			var _ty = y + arrow_y - sprite_get_height(spr_talk) - 2 + _bob;
			draw_box(_tx - 1, _ty - 1, sprite_get_width(spr_talk) + 2, sprite_get_height(spr_talk) + 2, COLOR_DARK);
			draw_sprite(spr_talk, 0, _tx, _ty);
		}
	}
}

// PAINEL
var _x = 0;
var _y = MAP_H;

draw_box(_x - 1, _y, GAME_W + 2, GAME_H - MAP_H + 1, COLOR_DARK);
draw_box(_x - 1, _y, GAME_W + 2, 1, COLOR_LIGHT);

// Corações: quadro 0 = cheio, 1 = metade, 2 = vazio
for (var i = 0; i < global.hp_max; i++) {
	var _frame = 2;
	if (global.hp >= i + 1) {
		_frame = 0;
	} else if (global.hp > i) {
		_frame = 1;
	}
	draw_sprite(spr_heart, _frame, _x + 4 + i * 10, _y + 8);
}
draw_box(_x + 56, _y, 1, GAME_H - MAP_H, COLOR_LIGHT);

// Os 6 espaços. O escolhido fica aceso
for (var i = 0; i < ITEM_SLOTS; i++) {
	var _sx = _x + 59 + i * 15;
	var _on = (i == global.item_selected);
	draw_box(_sx, _y + 4, 16, 16, COLOR_LIGHT);
	if (!_on) {
		draw_box(_sx + 1, _y + 5, 14, 14, COLOR_DARK);
	}
	if (i < array_length(global.items)) {
		var _sprite = item_sprite(global.items[i]);
		if (_sprite != -1) {
			if (_on) {
				draw_sprite_flat(_sprite, 0, _sx + 2, _y + 6, COLOR_DARK);
			} else {
				draw_sprite(_sprite, 0, _sx + 2, _y + 6);
			}
		}
	}
}
draw_box(_x + 152, _y, 1, GAME_H - MAP_H, COLOR_LIGHT);

// Sticks
if (global.show_sticks) {
	draw_sprite(spr_stick, 0, _x + 159, _y + 6);
	draw_letters(_x + 174, _y + 9, string(global.sticks) + "/" + string(global.sticks_goal), COLOR_LIGHT);
}

// Relógio: o disco gira, e o visor tampa a metade de baixo
draw_sprite_ext(spr_clock_disc, 0, _x + 219, _y + 18, 1, 1, -180 * clock_step / CLOCK_STEPS, c_white, 1);
draw_box(_x + 203, _y + 18, 32, 20, COLOR_DARK);
draw_sprite(spr_clock_frame, 0, _x + 204, _y + 4);

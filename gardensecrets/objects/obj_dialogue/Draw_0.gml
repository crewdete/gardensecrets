var _page = pages[page];
var _who = _page.speaker;
var _face = _who[$ "face"];
var _name = _who[$ "name"];
var _left = _who[$ "left"] ?? false;
var _small = _who[$ "small"] ?? false;
var _diary = _who[$ "diary"] ?? false;

// Diário: tela toda escura, sem painel
if (_diary) {
	draw_box(-2, -2, GAME_W + 4, GAME_H + 4, COLOR_DARK);
}

// Tamanho e lugar do balão
var _w = _small ? string_length(_page.rows[0]) * 8 + 16 : TEXT_LINE * 8 + 16;
var _h = _small ? 21 : 32;
if (_diary) {
	_w = DIARY_LINE * 8 + 16;
	_h = DIARY_ROWS * 11 + 10;
}
var _tag_h = (_face != undefined) ? 32 : 21;
var _x = (GAME_W - _w) div 2;
var _y = 8;
if (_diary) {
	_y = (GAME_H - _h - 2 - _tag_h) div 2;
} else if (at_bottom) {
	_y = MAP_H - 6 - _h;
}

draw_frame(_x, _y, _w, _h, COLOR_LIGHT);

// Texto já digitado
var _n = floor(typed);
for (var i = 0; i < array_length(_page.rows) && _n > 0; i++) {
	draw_letters(_x + 9, _y + 7 + i * 11, string_copy(_page.rows[i], 1, _n), COLOR_DARK);
	_n -= string_length(_page.rows[i]);
}

// Setinha: a moldura some só no espaço dela
if (typed >= page_length()) {
	var _ax = _x + _w - 16;
	var _bob = (arrow_timer div ARROW_TIME) mod 2;
	draw_box(_ax - 1, _y + _h - 3, 8, 3, COLOR_LIGHT);
	draw_sprite(spr_dialogue_arrow, 0, _ax, _y + _h - 5 + _bob);
}

// Rosto (ou nome) de quem fala, colado no balão
var _tag_w = (_face != undefined) ? 32 : string_length(_name) * 8 + 16;
var _tx = _left ? _x : _x + _w - _tag_w;
var _ty = (at_bottom && !_diary) ? _y - 2 - _tag_h : _y + _h + 2;
draw_frame(_tx, _ty, _tag_w, _tag_h, COLOR_DARK);
if (_face != undefined) {
	draw_sprite(_face, 0, _tx + 5, _ty + 5);
} else {
	draw_letters(_tx + 9, _ty + 7, _name, COLOR_LIGHT);
}

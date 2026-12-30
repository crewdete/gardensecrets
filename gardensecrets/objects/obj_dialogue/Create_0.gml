// O balão de fala. Quem abre é a função dialogue_start (script scr_dialogue).
on_end = undefined;
pages = [];      // cada balão: { speaker, rows, dots, shake }
page = 0;
typed = 0;       // quantas letras já apareceram
timer = 0;
arrow_timer = 0;
shaking = false;
at_bottom = false;

open = function(_lines) {
	for (var i = 0; i < array_length(_lines); i++) {
		var _line = _lines[i];
		var _speaker = speaker_get(_line.who);
		var _texts = dialogue_wrap(_line.text);
		for (var k = 0; k < array_length(_texts); k++) {
			array_push(pages, {
				speaker: _speaker,
				rows: _texts[k],
				dots: (_line.text == "..."),
				shake: _line.shake,
			});
		}
	}
	// Player na parte de cima do mapa: o balão vai pra baixo, pra não tampar ele
	at_bottom = instance_exists(obj_player) && obj_player.y < TILE * 5;
	shaking = pages[0].shake;
}

page_length = function() {
	return string_length(pages[page].rows[0]) + string_length(pages[page].rows[1]);
}

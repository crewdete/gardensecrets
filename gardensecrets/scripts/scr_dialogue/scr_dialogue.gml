// ============================================================
// SISTEMA DE FALAS
//
// Como usar:
//   dialogue_start([
//       line("test_npc", "Hello."),
//       line("boy", "..."),             // hesitação: pontos devagar
//       line("boy", "Oh no!", true),    // true = treme de leve
//   ]);
//
// Texto grande demais continua sozinho no próximo balão.
// As falas do jogo ficam todas no script scr_story.
// ============================================================

/// Uma fala
function line(_who, _text, _shake = false) {
	return { who: _who, text: _text, shake: _shake };
}

/// Quem pode falar. O menino fica na esquerda, os outros na direita.
///   face  = sprite de 22x22
///   name  = em vez do rosto, mostra um nome (diários e matérias)
///   diary = diário do menino: tela toda escura e caixa bem grande
///   small = caixinha pequena, de 1 linha
function speaker_get(_who) {
	switch (_who) {
		case "boy":      return { face: spr_face_boy, left: true };
		case "mom":      return { face: spr_face_mom };
		case "test_npc": return { face: spr_face_test_npc };
		case "save":     return { face: spr_face_save, small: true };
		case "my_diary": return { name: "My Diary", left: true, diary: true };
	}
	return { name: _who };
}

/// Abre uma conversa. _on_end = função pra rodar quando ela acabar (opcional)
function dialogue_start(_lines, _on_end = undefined) {
	if (instance_exists(obj_dialogue) || array_length(_lines) == 0) {
		return;
	}
	var _box = instance_create_depth(0, 0, -11000, obj_dialogue);
	_box.on_end = _on_end;
	_box.open(_lines);
	keyboard_clear(vk_space); // o mesmo aperto não pula a primeira fala
}

/// Quebra o texto em balões, sem cortar palavra.
/// _cols = letras por linha, _lines = linhas por balão
function dialogue_wrap(_text, _cols = TEXT_LINE, _lines = 2) {
	var _words = string_split(_text, " ", true);
	var _rows = [];
	var _row = "";
	for (var i = 0; i < array_length(_words); i++) {
		var _word = _words[i];
		// Palavra maior que a linha inteira: não tem jeito, corta
		while (string_length(_word) > _cols) {
			if (_row != "") {
				array_push(_rows, _row);
				_row = "";
			}
			array_push(_rows, string_copy(_word, 1, _cols));
			_word = string_delete(_word, 1, _cols);
		}
		if (_row == "") {
			_row = _word;
		} else if (string_length(_row) + 1 + string_length(_word) <= _cols) {
			_row += " " + _word;
		} else {
			array_push(_rows, _row);
			_row = _word;
		}
	}
	array_push(_rows, _row);

	var _pages = [];
	for (var i = 0; i < array_length(_rows); i += _lines) {
		var _page = [];
		for (var k = i; k < min(i + _lines, array_length(_rows)); k++) {
			array_push(_page, _rows[k]);
		}
		array_push(_pages, _page);
	}
	return _pages;
}

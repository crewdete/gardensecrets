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
// As frases do jogo ainda NÃO estão aqui: entram cena por cena.
// ============================================================

/// Uma fala
function line(_who, _text, _shake = false) {
	return { who: _who, text: _text, shake: _shake };
}

/// Quem pode falar. O menino fica na esquerda, os outros na direita.
///   face  = sprite de 22x22
///   name  = em vez do rosto, mostra um nome (diários e matérias)
///   dark  = tela toda escura
///   small = caixinha pequena, de 1 linha
function speaker_get(_who) {
	switch (_who) {
		case "boy":      return { face: spr_face_boy, left: true };
		case "test_npc": return { face: spr_face_test_npc };
		case "save":     return { face: spr_face_save, small: true };
		case "my_diary": return { name: "My Diary", left: true, dark: true };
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

/// Quebra o texto em balões de 2 linhas, sem cortar palavra
function dialogue_wrap(_text) {
	var _words = string_split(_text, " ", true);
	var _rows = [];
	var _row = "";
	for (var i = 0; i < array_length(_words); i++) {
		var _word = _words[i];
		// Palavra maior que a linha inteira: não tem jeito, corta
		while (string_length(_word) > TEXT_LINE) {
			if (_row != "") {
				array_push(_rows, _row);
				_row = "";
			}
			array_push(_rows, string_copy(_word, 1, TEXT_LINE));
			_word = string_delete(_word, 1, TEXT_LINE);
		}
		if (_row == "") {
			_row = _word;
		} else if (string_length(_row) + 1 + string_length(_word) <= TEXT_LINE) {
			_row += " " + _word;
		} else {
			array_push(_rows, _row);
			_row = _word;
		}
	}
	array_push(_rows, _row);

	var _pages = [];
	for (var i = 0; i < array_length(_rows); i += 2) {
		array_push(_pages, [_rows[i], (i + 1 < array_length(_rows)) ? _rows[i + 1] : ""]);
	}
	return _pages;
}

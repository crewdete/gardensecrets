// Pai de todos os NPCs. Cada NPC troca estas funções pelas dele.

// A conversa
talk = function() {
}

// Tem assunto novo? Se sim, aparece a setinha em cima da cabeça
has_news = function() {
	return false;
}

// Onde a setinha fica, contando do canto do objeto. Ela some depois da primeira conversa.
arrow_x = TILE / 2;
arrow_y = 0;

// Sprites por direção: 0 = direita, 1 = cima, 2 = esquerda, 3 = baixo.
// Vazio = NPC de um sprite só, que não vira.
dir_sprite = [];

look = function(_dir) {
	if (array_length(dir_sprite) == 4) {
		sprite_index = dir_sprite[_dir];
	}
}

look_at_player = function() {
	look((obj_player.facing + 2) mod 4);
}

// ANDAR: walk_path([1, 1, 2], função) anda cada direção da lista e depois roda a função.
walk_dirs = [];
walk_end = undefined;
move_timer = 0;

walk_path = function(_dirs, _on_end = undefined) {
	walk_dirs = _dirs;
	walk_end = _on_end;
}

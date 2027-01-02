// A ESCADA da casa na árvore, quebrada. O conserto com os sticks entra no Passo 5.
event_inherited();
depth = -60; // na frente da árvore
arrow_x = 12;             // em cima do telhado da casa na árvore
arrow_y = -33;

has_news = function() {
	return !story_done("ladder");
}

talk = function() {
	// Da segunda vez em diante, só a última frase
	if (story_done("ladder")) {
		dialogue_start(story_ladder_again());
		return;
	}
	dialogue_start(story_ladder_broken(), function() {
		story_set("ladder");
		global.show_sticks = true; // só agora o contador de sticks aparece no painel
	});
}

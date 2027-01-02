// A ESCADA da casa na árvore, quebrada. O conserto com os sticks entra no Passo 5.
event_inherited();
depth = -60; // na frente da árvore

talk = function() {
	dialogue_start(story_ladder_broken(), function() {
		story_set("ladder");
		global.show_sticks = true; // só agora o contador de sticks aparece no painel
	});
}

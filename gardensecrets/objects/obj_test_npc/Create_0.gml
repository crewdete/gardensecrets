// NPC DE TESTE: só pra ver o sistema de falas. Não faz parte do jogo.
event_inherited();

talk = function() {
	dialogue_start([
		line("test_npc", "Placeholder text."),
		line("boy", "..."),
		line("boy", "This is a long placeholder, so it goes on in the next balloon by itself."),
		line("test_npc", "Shaking placeholder!", true),
	]);
}

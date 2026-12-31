// PORTA: sólida. O player fica na frente, empurra, e ele aparece direto em outra room (corte seco).
// Na room, dá dois cliques na porta e abre "Variables":
//   target_room = pra onde ela leva
//   need        = o que precisa ter acontecido na história pra ela abrir (vazio = sempre abre)
//   shown       = desligado: não aparece (na casa vista do quintal, a entrada já está no desenho da casa)
// Na volta, o player aparece do lado da porta de lá que leva pra cá.
depth = 50;

push = function() {
	if (need != "" && !story_done(need)) {
		// Trancada: a fala de cada tranca fica no scr_story
		switch (need) {
			case "mom_day1": dialogue_start(story_garden_locked()); break;
		}
		return;
	}
	room_change(target_room);
}

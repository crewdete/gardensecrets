// CENA DA CHEGADA: diário na tela preta, conversa na frente da casa, e a mãe entra.
// Só acontece uma vez. As falas ficam no script scr_story.
if (SKIP_OPENING) {
	story_set("arrival");
	instance_destroy(obj_mom);
}
if (story_done("arrival")) {
	instance_destroy();
	exit;
}
global.cutscene = true;
started = false;

talk_arrival = function() {
	dialogue_start(story_arrival(), mom_goes_in);
}

mom_goes_in = function() {
	// cima, cima, esquerda: até a frente da porta
	obj_mom.walk_path([1, 1, 2], function() {
		instance_destroy(obj_mom);
		global.cutscene = false;
		story_set("arrival");
		instance_destroy(obj_arrival);
	});
}

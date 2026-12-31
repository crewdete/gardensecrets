// Primeiro quadro: vira os dois de frente e abre o diário
if (!started) {
	started = true;
	obj_player.facing = 0;
	obj_player.sprite_index = obj_player.dir_sprite[0];
	obj_mom.look(2);
	dialogue_start(story_opening(), talk_arrival);
}

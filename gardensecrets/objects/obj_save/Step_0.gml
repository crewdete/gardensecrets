timer++;
if (timer == SAVE_SPARKLE_TIME) {
	sprite_index = spr_save;
	image_index = 0;
}

// O player passou por cima
if (timer > SAVE_SPARKLE_TIME && !instance_exists(obj_dialogue) && instance_exists(obj_player)) {
	if (obj_player.x == x && obj_player.y == y && !obj_player.is_halfway()) {
		global.save_waiting = false;
		save_write();
		dialogue_start([line("save", "Game saved.")]);
		instance_destroy();
	}
}

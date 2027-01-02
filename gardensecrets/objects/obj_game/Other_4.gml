// Entrou numa room por uma porta ou pela borda da tela
if (came_from != noone) {
	if (instance_exists(obj_player)) {
		if (came_edge) {
			edge_arrive(came_facing, came_x, came_y);
		} else {
			door_arrive(came_from, came_facing);
		}
	}
	came_from = noone;
}

// Trocou de tela sem pegar o save: ele aparece de novo perto do player
if (global.save_waiting) {
	save_spawn();
}

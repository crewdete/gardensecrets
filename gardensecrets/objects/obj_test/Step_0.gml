if (instance_exists(obj_dialogue)) {
	exit;
}
if (keyboard_check_pressed(ord("T"))) {
	if (global.day_progress >= 1) {
		day_next();
	} else {
		day_advance(1 / CLOCK_STEPS);
	}
}
if (keyboard_check_pressed(ord("H"))) {
	global.hp = max(0, global.hp - 0.5);
}
if (keyboard_check_pressed(ord("J"))) {
	global.hp = min(global.hp_max, global.hp + 0.5);
}
if (keyboard_check_pressed(ord("K"))) {
	global.sticks = min(global.sticks_goal, global.sticks + 1);
}
if (keyboard_check_pressed(ord("I"))) {
	dialogue_start([line("my_diary", "Placeholder diary page.")]);
}
if (keyboard_check_pressed(ord("L"))) {
	save_load();
}

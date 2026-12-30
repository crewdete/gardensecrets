timer++;

// Tremor bem de leve, só enquanto a fala pede
if (instance_exists(obj_dialogue) && obj_dialogue.shaking) {
	if (timer mod SHAKE_TIME == 0) {
		shake_x = irandom_range(-SHAKE_SIZE, SHAKE_SIZE);
		shake_y = irandom_range(-SHAKE_SIZE, SHAKE_SIZE);
	}
} else {
	shake_x = 0;
	shake_y = 0;
}

// O relógio gira aos poucos até a hora certa, SEMPRE no sentido horário.
// Uma volta inteira = dia + noite. Pra chegar na manhã seguinte ele completa a volta.
var _target = round(global.day_progress * CLOCK_STEPS);
if (clock_step != _target) {
	clock_timer++;
	if (clock_timer >= 15) {
		clock_timer = 0;
		clock_step = (clock_step + 1) mod (CLOCK_STEPS * 2);
	}
}

// Escolher o item: teclas 1 a 6 ou rodinha do mouse
if (!instance_exists(obj_dialogue)) {
	for (var i = 0; i < ITEM_SLOTS; i++) {
		if (keyboard_check_pressed(ord("1") + i)) {
			global.item_selected = i;
		}
	}
	if (mouse_wheel_down()) {
		global.item_selected = (global.item_selected + 1) mod ITEM_SLOTS;
	}
	if (mouse_wheel_up()) {
		global.item_selected = (global.item_selected + ITEM_SLOTS - 1) mod ITEM_SLOTS;
	}
}

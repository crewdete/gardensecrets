// ============================================================
// ESTADO DO JOGO: vida, itens, sticks e relógio
// ============================================================

/// Jogo novo
function state_new() {
	global.hp = START_HP;
	global.hp_max = START_HP;
	global.items = [];
	global.item_selected = 0;
	global.sticks = 0;
	global.sticks_goal = 8;
	global.show_sticks = false;  // aparece quando ele acha a escada quebrada, some depois do conserto
	global.day = 1;
	global.day_progress = 0;     // 0 = de manhã, 1 = noite
	global.save_waiting = false; // o save apareceu e ainda não foi pego
	global.save_used = false;    // o save deste dia já apareceu
	global.start_position = undefined;
	global.story = {};           // o que já aconteceu na história
	global.cutscene = false;     // cena acontecendo: o player não anda
}

// ---------------- História ----------------

/// Marca que algo aconteceu. Ex.: story_set("mom_day1")
function story_set(_name) {
	global.story[$ _name] = true;
}

/// Isso já aconteceu?
function story_done(_name) {
	return global.story[$ _name] ?? false;
}

// ---------------- Itens ----------------

/// Sprite de cada item (12x12)
function item_sprite(_item) {
	switch (_item) {
		case "sword": return spr_sword;
		case "axe":   return spr_axe;
	}
	return -1;
}

function item_has(_item) {
	return array_contains(global.items, _item);
}

/// Coloca no primeiro espaço livre. Devolve false se já tem ou se não cabe.
function item_add(_item) {
	if (item_has(_item) || array_length(global.items) >= ITEM_SLOTS) {
		return false;
	}
	array_push(global.items, _item);
	return true;
}

function item_remove(_item) {
	var _i = array_get_index(global.items, _item);
	if (_i != -1) {
		array_delete(global.items, _i, 1);
	}
}

/// O item aceso no painel ("" se o espaço estiver vazio)
function item_current() {
	return (global.item_selected < array_length(global.items)) ? global.items[global.item_selected] : "";
}

// ---------------- Relógio ----------------

/// Anda o relógio. A história chama isto quando o player avança. 1 = o dia inteiro.
function day_advance(_amount) {
	global.day_progress = clamp(global.day_progress + _amount, 0, 1);
	if (global.day_progress >= 0.5 && !global.save_used) {
		global.save_used = true;
		global.save_waiting = true;
		save_spawn();
	}
}

/// Começa o próximo dia
function day_next() {
	global.day++;
	global.day_progress = 0;
	global.save_used = false;
	global.save_waiting = false;
	instance_destroy(obj_save);
}

// Roda sozinho quando o jogo abre, antes de qualquer objeto
state_new();

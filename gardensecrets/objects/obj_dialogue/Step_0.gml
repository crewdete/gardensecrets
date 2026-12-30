var _page = pages[page];
var _length = page_length();

// Digita
if (typed < _length) {
	if (_page.dots) {
		timer++;
		if (timer >= DOT_TIME) {
			timer = 0;
			typed++;
		}
	} else {
		typed = min(typed + TEXT_SPEED / 60, _length);
	}
	arrow_timer = 0;
} else {
	arrow_timer++;
}

// Espaço: mostra tudo, ou passa pro próximo balão
if (keyboard_check_pressed(vk_space)) {
	keyboard_clear(vk_space);
	if (typed < _length) {
		typed = _length;
	} else {
		page++;
		typed = 0;
		timer = 0;
		arrow_timer = 0;
		if (page >= array_length(pages)) {
			page--;
			shaking = false;
			instance_destroy();
			if (on_end != undefined) {
				on_end();
			}
			exit;
		}
		shaking = pages[page].shake;
	}
}

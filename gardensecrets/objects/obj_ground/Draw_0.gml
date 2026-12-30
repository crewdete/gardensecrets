// Some enquanto tem alguma coisa em cima (player, móvel, casa...). Quando ela sai, volta sozinho.
if (!ground_covered(x, y)) {
	draw_self();
}

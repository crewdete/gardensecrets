draw_self();
// O tijolo foi desenhado pra continuar no vizinho. Na última parede, fecha a beirada
// repetindo a penúltima coluna de pixels na última: o tijolo termina reto.
if (last) {
	draw_sprite_part(sprite_index, image_index, TILE - 2, 0, 1, TILE, x + TILE - 1, y);
}

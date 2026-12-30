// Põe a tela do jogo na janela. O tremor é aqui porque, depois de ampliado,
// dá pra mexer menos de 1 pixel do jogo: fica bem de leve.
var _pos = application_get_position();
var _scale = (_pos[2] - _pos[0]) / GAME_W;

draw_clear(COLOR_DARK);
gpu_set_blendenable(false);
draw_surface_ext(application_surface, _pos[0] + shake_x, _pos[1] + shake_y, _scale, _scale, 0, c_white, 1);

// O painel não treme
if (shake_x != 0 || shake_y != 0) {
	draw_surface_part_ext(application_surface, 0, MAP_H, GAME_W, GAME_H - MAP_H, _pos[0], _pos[1] + MAP_H * _scale, _scale, _scale, c_white, 1);
}
gpu_set_blendenable(true);

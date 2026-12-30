// Cuida da janela, do painel e do tremor da tela.
// O player cria este objeto sozinho: não precisa colocar na room.

window_set_caption("Garden Secrets");
randomise();
state_new();

// Tela ampliada sem borrar
gpu_set_texfilter(false);
surface_resize(application_surface, GAME_W, GAME_H);

var _w = GAME_W * WINDOW_SCALE;
var _h = GAME_H * WINDOW_SCALE;
window_set_rectangle((display_get_width() - _w) div 2, (display_get_height() - _h) div 2, _w, _h);

camera = camera_create_view(0, 0, GAME_W, GAME_H);
clock_step = 0;    // posição do relógio agora (a volta inteira tem CLOCK_STEPS * 2)
clock_timer = 0;
shake_x = 0;
shake_y = 0;
timer = 0;

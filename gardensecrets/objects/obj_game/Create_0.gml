// Cuida da janela, do painel e do tremor da tela.
// O player cria este objeto sozinho: não precisa colocar na room.

window_set_caption("Garden Secrets");
randomise();

// Tela ampliada sem borrar
gpu_set_texfilter(false);
surface_resize(application_surface, GAME_W, GAME_H);
application_surface_draw_enable(false); // quem põe a tela na janela é o evento Post Draw

var _w = GAME_W * WINDOW_SCALE;
var _h = GAME_H * WINDOW_SCALE;
window_set_rectangle((display_get_width() - _w) div 2, (display_get_height() - _h) div 2, _w, _h);

camera = camera_create_view(0, 0, GAME_W, GAME_H);
clock_step = 0;    // posição do relógio agora (a volta inteira tem CLOCK_STEPS * 2)
clock_timer = 0;
shake_x = 0;       // tremor, em pixels do monitor
shake_y = 0;
timer = 0;
came_from = noone;         // de onde veio, enquanto troca de room por uma porta
came_edge = false;         // saiu pela borda da tela, e não por uma porta
came_x = 0;
came_y = 0;
came_facing = 3;           // e pra onde o player estava olhando

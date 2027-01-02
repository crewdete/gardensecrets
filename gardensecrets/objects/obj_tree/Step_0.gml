// ÁRVORE: só o tronco bloqueia (12x12, embaixo do desenho).
// Atrás dela, a copa tampa o player. Na frente, o player aparece por cima.
if (instance_exists(obj_player)) {
	depth = ((obj_player.y < bbox_top) ? -50 : 40) - y * 0.05; // a árvore mais pra baixo fica na frente
}

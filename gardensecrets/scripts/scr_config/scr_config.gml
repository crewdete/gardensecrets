// ============================================================
// CONFIGURAÇÕES DO JOGO
// Os números que dá pra ajustar ficam todos aqui.
// Tempos em quadros: 60 = 1 segundo.
// ============================================================

// --- Tamanhos (em pixels) ---
#macro TILE 12             // tamanho de 1 bloquinho
#macro GAME_W 240          // largura da tela (20 bloquinhos)
#macro GAME_H 144          // altura da tela (12 bloquinhos)
#macro MAP_H 120           // altura do mapa (10 bloquinhos); embaixo fica o painel

// --- Janela ---
#macro WINDOW_SCALE 5      // quantas vezes a tela é ampliada (5 = janela de 1200x720)

// --- Cores ---
#macro COLOR_LIGHT #D2D0C7
#macro COLOR_DARK #1F1E1B

// --- Player ---
#macro MOVE_TIME 11        // quanto demora pra andar 1 bloquinho
#macro MOVE_HALF_TIME 5    // quanto desse tempo ele aparece no meio dos dois bloquinhos

// --- Falas ---
#macro TEXT_SPEED 17       // letras por segundo
#macro DOT_TIME 13         // no balão de "...", quanto demora cada ponto
#macro TEXT_LINE 18        // letras por linha
#macro ARROW_TIME 24       // de quanto em quanto tempo a setinha pula
#macro SHAKE_TIME 4        // de quanto em quanto tempo o tremor muda (é sempre de 1 pixel)

// --- Vida e itens ---
#macro START_HP 6          // corações no começo
#macro ITEM_SLOTS 6        // espaços do painel

// --- Relógio e save ---
#macro CLOCK_STEPS 8       // em quantos passos o relógio vai do dia pra noite
#macro SAVE_DISTANCE 3     // a quantos bloquinhos do player o save aparece
#macro SAVE_SPARKLE_TIME 75 // quanto dura o brilhinho antes do ícone

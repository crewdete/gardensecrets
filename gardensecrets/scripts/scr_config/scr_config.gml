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

// --- Falas ---
#macro TEXT_SPEED 17       // letras por segundo
#macro DOT_TIME 13         // no balão de "...", quanto demora cada ponto
#macro TEXT_LINE 18        // letras por linha
#macro ARROW_TIME 24       // de quanto em quanto tempo a setinha pula
#macro SHAKE_TIME 7        // de quanto em quanto tempo o tremor muda
#macro SHAKE_SIZE 2        // força do tremor, em pixels do MONITOR (1 pixel do jogo = 5 do monitor)
#macro DIARY_LINE 25       // no diário do menino: letras por linha
#macro DIARY_ROWS 8        // e linhas por página

// --- Vida e itens ---
#macro START_HP 5          // corações no começo
#macro ITEM_SLOTS 6        // espaços do painel

// --- Relógio e save ---
#macro CLOCK_STEPS 8       // em quantos passos o relógio vai do dia pra noite
#macro SAVE_DISTANCE 7     // raio, em bloquinhos, em volta do player onde o save pode aparecer
#macro SAVE_SPARKLE_TIME 75 // quanto dura o brilhinho antes do ícone

// --- NPCs ---
#macro NPC_MOVE_TIME 13    // quanto um NPC demora pra andar 1 bloquinho (o player é 11)

// --- Teste ---
#macro SKIP_OPENING false  // true = pula a abertura e a chegada, pra testar mais rápido

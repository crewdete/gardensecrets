# GARDEN SECRETS: CONTEXTO COMPLETO DO PROJETO

Jogo feito em dupla no GameMaker: o Claude programa, o usuário faz o visual e monta os cenários.
**O nome é "Garden Secrets", separado.** É provisório: ele pensa em trocar por um nome mais diferente, talvez em outra língua. As pastas e arquivos continuam `gardensecrets`.
Este arquivo guarda todas as decisões. **Atualizar sempre que uma decisão mudar.**

Onde está cada coisa:
- `docs/roteiro-jogo.md`: falas, bloqueios e fases do JOGO. É a fonte da verdade da história no jogo.
- `docs/historia-rascunho.md`: o passado, os personagens e o que foi recusado.
- `docs/gardensecrets-dossie.pdf`: o dossiê técnico. `docs/gardensecrets-livro.pdf`: o livro, que tem mais detalhes que o jogo e pode ser diferente.
- `docs/gardensecrets-fases.pdf` é ANTIGO, não usar.
- Para mudar os PDFs: editar `docs/fonte/dossie.html` ou `docs/fonte/livro.txt` e rodar `bash docs/fonte/gerar-pdfs.sh`.

## Estado atual (02/01/2027)
- Aplicado no jogo: 12x12, tela 20x10, cores novas, balão de fala, painel, relógio e save. **O usuário testou com F5 e aprovou.** O relógio agora gira só no sentido horário (falta ele confirmar que viu).
- Passo 2 (CASA): **testado com F5 e aprovado por ele em 30/12/2026** (programação). Faltam os desenhos dele. `rm_front` (frente, o jogo começa nela), `rm_house`, `rm_garden` (quintal dos fundos). SEM tilesets: cada peça é um objeto com sprite próprio.
- **Ajustes testados com F5 e aprovados em 31/12/2026:** parede única na casa, 5 corações, painel com o stick sem encostar na barra nem no número.
- Livro versão 3: narração do livro antigo (ele prefere esse jeito de contar) + diálogos, pai e bullying da versão nova. Dossiê aprovado, não precisa refazer.
- **Desenhos DELE (nunca sobrescrever), 31/12/2026:** spr_player_* e spr_mom_* (4 direções, 2 quadros cada, a mãe com trancinhas), spr_face_boy, spr_face_mom, spr_house, spr_house_back, spr_door, spr_floor, spr_grass, spr_bush, spr_fence, spr_path, spr_table, spr_table_dinner, spr_stick, spr_clock_disc, spr_save (coração vazio que se enche), spr_save_sparkle. Também dele: spr_window, spr_trail (4 pixelzinhos), spr_treehouse (mudou em 02/01/2027: copa ligada na parede, porta menor, maçaneta e janela mais baixas). O spr_bush atual (opção B, folhas tipo foguinho) foi feito pelo Claude a pedido dele. **Ainda faltam:** spr_wall_top, spr_bed, spr_face_save, spr_sword, spr_axe. Ele quer manter como estão: spr_dialogue_arrow, spr_talk, spr_heart.
- Livro também em inglês: `docs/gardensecrets-livro-en.pdf`, fonte `docs/fonte/livro-en.txt`. Mudou um, mudar o outro.
- Passo 3 (MÃE): **testado com F5 e aprovado por ele em 31/12/2026.** Abertura (`obj_arrival`), mãe (`obj_mom`), setinha, porta do jardim trancada até falar com ela. Ele mudou umas falas no `scr_story`.
- Passo 4 (QUINTAL): **testado com F5 e aprovado por ele em 02/01/2027.** Troca de tela pela borda pronta. Peças novas: `obj_well`, `obj_lantern`, `obj_tree`, `obj_treehouse`, `obj_ladder` (quebrada; o conserto é do Passo 5) e `obj_exit` (saída invisível na borda, variável `target_room`; saída deitada só vale pra cima e pra baixo, em pé só pros lados). Tela nova: `rm_treehouse_yard`. Faltam os desenhos dele: spr_well_closed, spr_lantern_off, spr_tree (2 quadros), spr_ladder_broken.
- Já combinados e ainda NÃO programados, entram no passo deles: tela de item, bloqueios, barra estilo Undertale, inimigos, escuro do túnel com lampião, cutscenes.


## 1. COMO FALAR COM O USUÁRIO
- Português do Brasil, simples e direto. Explicar termo técnico quando usar.
- Ele costuma mandar mensagem por voz, então pode vir palavra errada. Se algo não fizer sentido, perguntar.
- Quando pedir opinião, dar uma recomendação clara.
- O trabalho é parte por parte, e as coisas mudam no caminho.


## 2. QUEM FAZ O QUÊ

O Claude faz a programação (back-end):
- Objetos, código, colisões, movimento, vida, ataque, inimigos.
- Itens, inventário, painel, diálogos, trocas com NPCs, puzzles.
- Troca de ambiente (casa, túnel etc.), luz da vela, cutscenes.
- Regras do que quebra, com qual item e o que solta.
- Sprites provisórios, já com o nome e o tamanho certos (ver LIMITES).
- A primeira versão de todos os textos do jogo.

O usuário faz o visual e a montagem (front-end):
- Todos os sprites finais. Ele troca a imagem dentro do sprite que o Claude criou, sem apagar nem renomear. Nunca sobrescrever um sprite que ele já desenhou.
- A montagem dos cenários. É como um quebra-cabeça: o Claude programa as peças, e ele arrasta pra room e monta do jeito dele.
- A reescrita dos diálogos. Ele vai usar gíria e escrever errado DE PROPÓSITO. Não corrigir o que ele reescrever.

Por isso, cada peça precisa funcionar sozinha quando colocada na room. O que muda de uma pra outra (fala, item, destino da porta, o que o NPC quer e dá) deve ser fácil de editar na própria peça, de preferência com as variáveis da instância (Variable Definitions), sem mexer no código.

LIMITES (pedidos pelo usuário, valem sempre):
- O Claude NUNCA cria arte definitiva: todo sprite final é do usuário. **Mudou em 30/12/2026, a pedido dele:** os placeholders agora são NO TEMA (a cerca parece cerca, o caminho são pedrinhas), simples, em vez de quadrado liso com letra. A pedido dele, o Claude também faz um EXEMPLO do menino, da mãe e dos rostos, só pra ele ter ideia: ele redesenha todos. A interface simples (coração, moldura, setinha, letras, visor do relógio) continua liberada. Pode dar ideias de arte.
- Compilação: autorizada só com `bash tools/compilar.sh`, que apaga a versão anterior e deixa uma única compilação (em %LOCALAPPDATA%\Temp\gardensecrets-build, fora do repositório). Não compilar em outros lugares nem deixar sobras. O teste jogando é do usuário, com o F5.


## 3. PROJETO E TÉCNICA
- Engine: GameMaker, IDE versão 2024.4.1.152, linguagem GML (não Visual).
- O jogo é pra PC.
- Repositório no GitHub: crewdete/gardensecrets.
- Projeto: `gardensecrets/gardensecrets.yyp`, dentro da pasta do repositório.
- Branch: `claude/exciting-shannon-fnb8av`. É nela que está a pasta docs, com o PDF.
- As pastas internas têm nome em português: Sprites, Objetos, Scripts, Cenas, Fontes, Conjuntos de tiles etc.
- Os arquivos .yy e .yyp mudam de formato entre versões. Antes de criar recursos, olhar os que já existem e seguir o formato da 2024.4. O projeto não pode deixar de abrir.


## 4. COMO A GENTE TRABALHA
1. O usuário salva tudo no GameMaker antes de pedir algo.
2. O Claude programa um passo pequeno. Enquanto isso, o usuário não mexe no projeto.
3. O Claude avisa que terminou e diz exatamente o que testar.
4. **O projeto tem que estar FECHADO no GameMaker (pode ficar na página inicial) enquanto o Claude aplica mudanças.** Depois o usuário abre, aperta F5 e testa. Motivo: em 30/12/2026 ele estava aberto, recarregou só uma parte e, no F5, salvou por cima sem as peças novas. O Claude confere o título da janela do GameMaker antes de copiar.
   Se ele desenhou algo, salvar antes de fechar.
5. O usuário diz o que ficou bom, o que ficou ruim, ou copia o erro.
   **Antes de toda entrega, rodar o robô:** `bash tools/robo/testar.sh` (continuidade, todos os bloquinhos, jogando sozinho e jogos novos; usa uma cópia e não toca no save dele). Só a continuidade, em 1 segundo: `perl tools/robo/continuidade.pl`. Tela nova: incluir no `robo_create.gml`.
6. Em TODO passo, o Claude lista TODOS os sprites que o usuário precisa desenhar (nome, tamanho, cor e o que é), sem esquecer nenhum. **E TODA mensagem termina com a listinha do que ele ainda precisa desenhar** (pedido em 31/12/2026).
7. Funcionando, ele desenha os sprites, monta o cenário, e a gente vai pro próximo passo.

O GitHub é o backup: no fim de cada passo, lembrar de fazer commit e push, ou perguntar se quer que o Claude faça. Não mexer na branch main sem pedido.

Ser honesto: se não conseguiu testar alguma coisa, dizer.


## 5. VISUAL E TAMANHOS
- Estilo 1-bit, só duas cores: clara **#D2D0C7** e escura **#1F1E1B**. Fundo ESCURO e traço CLARO, dentro e fora. A cor é fixa: não muda com a hora.
- Visão de cima, como Pokémon e Zelda.
- Bloquinho de 12x12. Tela de 240x144 = mapa de 20x10 + painel de 2 linhas embaixo. Janela 5x (1200x720).
- Câmera fixa. Quando o player sai pela borda, troca pra próxima tela.
- Túneis: corredores de 1 bloquinho de largura, no escuro.
- Para trocar de cor: macros em `scr_config`, fundo das rooms e os PNGs dos sprites.

Tamanhos (múltiplos de 12):
- Player, NPC, item, inimigo, mato, porta: 12x12
- Tronco caído 36x12, escada 12x24, mesa 36x12, cama 12x24, casa vista do quintal 60x36, poço 36x48 (com os braços), lanterna do poço 12x12, caixa da família 36x24, árvore 36x48 (2 quadros, vento pra direita, 2 por segundo), casa na árvore 48x60, casa 60x48
- Rosto do balão: 22x22. Disco do relógio: 28x28. Tela de item: 48x48 (sugestão).
- **Usar os sprites que ele já fez:** pra mudar um arranjo (ex.: a curva do caminho de pedras), só reposicionar as peças. Não criar sprite nem objeto novo, nem mexer no dele, sem ser realmente necessário.
- Coisa grande é UM sprite só. Árvore: tronco e copa no mesmo desenho; o código cuida da colisão e da profundidade. Exceção: a porta é separada da casa.
- Chão, parede, cerca, mato, graminha e caminho são peças de 12x12 que se repetem, cada uma com seu sprite e seu objeto (nada de folha de tiles com peça vazia). O usuário arrasta pra room, ou segura Alt e clica pra pintar várias.
- Pouca variação, consistente, como jogo de Game Boy: um desenho só de cada coisa. Graminha e mato têm animaçãozinha (2 quadros, ele pode pôr mais).

Regras dos sprites:
- Origem em Top Left (o disco do relógio é no centro).
- Tudo na cor clara com fundo transparente. No espaço aceso do painel, o código escurece o item sozinho.
- O usuário edita a imagem DENTRO do sprite que já existe (Edit Image), sem mudar nome nem tamanho.
- Colisão é com o Claude. Na árvore, só o tronco bloqueia.

Já existem com provisório: spr_player_right/left/up/down, spr_face_boy, spr_sword, spr_axe, spr_stick, spr_clock_disc, spr_save, spr_save_sparkle, spr_face_save. Do Claude: spr_heart, spr_dialogue_arrow, spr_clock_frame, spr_font. Só teste: spr_wall, spr_test_npc, spr_face_test_npc.
Passo 2 (provisórios no tema): spr_house, spr_house_back, spr_door, spr_window, spr_table, spr_table_dinner, spr_bed, spr_floor, spr_wall_top, spr_grass, spr_bush, spr_fence, spr_path.
Lista completa do que falta: dossiê, arquivo 16.


## 6. REFERÊNCIAS

Copiar o FUNCIONAMENTO e o estilo, não a arte nem a história.

Woodland, de thatsmaik, um jogo de Playdate. É a referência principal de mecânica:
- https://thatsmaik.itch.io/woodland
- https://www.youtube.com/watch?v=OwjKVwT_fDo
- Vídeo de gameplay já visto (29/12/2026). Dele vêm: fundo escuro com traço claro, balão claro com moldura, setinha pulando, andar de bloquinho em bloquinho, corações, sticks, itens que abrem caminho, trocas com NPCs e telas separadas.

CAT WORLD, da Pawprints, também de Playdate. É a referência visual:
- https://www.youtube.com/watch?v=IU9-dQMIhkI

Reanimal: referência de clima pro final, cinematográfico, com o poço.

Imagens de referência (o usuário já mandou no chat; são de funcionamento e clima, não pra copiar a arte). O limite do cenário é feito só com mato e árvores:
1. FLORESTA COM RIO (800x480, ou 200x120 ampliado 4x, 25x15 bloquinhos): fundo claro (o nosso é escuro), mato em tufos servindo de parede, troncos caídos de 24x8, player pequeno e escuro. É o estilo da nossa floresta. O nosso jogo NÃO tem rio.
2. TÚNEL: tela preta, com corredores claros de 1 bloquinho de largura que viram e se dividem, e objetos encostados nas paredes. É assim que os túneis devem ser.
3. FLORESTA COM CAMINHO: caminho de terra pontilhado atravessando a tela, pinheiros de 32x40, cogumelos, lápides, tronco caído e mato fechado nas bordas. É o estilo da nossa floresta.
4. DIÁLOGO: caixa escura com moldura clara, 4 linhas de texto, setinha embaixo à direita e, logo abaixo da caixa, uma caixinha com o rosto de quem fala. O nosso tem o balão claro, menor, com o rosto embaixo.
5. SALA DE TÚNEL COM ARMADILHAS (mandada depois, 1920x1080): fundo escuro, paredes de tijolo, colunas, blocos grandes e obstáculos no corredor. É referência pras flechas que saem da parede nos túneis.


## 7. MECÂNICAS
Os números ficam no script `scr_config`.

**Movimento.** WASD. De 1 em 1 bloquinho, a cada 11 quadros, SEM quadro no meio. 4 sprites de 1 quadro. Parado, continua olhando pra última direção. Conversando, não anda até o último balão fechar.

**Espaço.** Conversa, interage, usa o item escolhido e avança a fala.

**Vida.** 5 corações (mudou de 6 em 31/12/2026). Os baús vão precisar de lugar no painel pros corações a mais: resolver quando chegarem. TODO golpe tira meio. O coração que cai cura 1 inteiro. Só baús aumentam o máximo. Ao morrer, volta pra um ponto fixo com os itens.

**Painel.** Corações | 6 espaços | sticks "3/8" (só aparece depois que ele olha a escada quebrada, some depois do conserto) | relógio. Teclas 1 a 6 ou rodinha escolhem o item. Sem contador de chaves. Máximo na história: 5 itens (espada, machado, pá, lampião, chave). A página arrancada não é item.

**Relógio.** Redondo, como o do Minecraft: disco metade sol, metade noite, com um visor fixo que tampa a parte de baixo. Anda pelo PROGRESSO (`day_advance`), não em tempo real. **Gira só no sentido horário, nunca volta:** pra chegar na manhã seguinte, completa a volta.

**Ambientes** (`scr_room`). `obj_door` é sólida, com um sprite só (fechada), e tem a variável `target_room`. O player fica na frente, empurra, e é CORTE SECO (sem escurecer): ele aparece do lado da porta de lá que leva de volta, na mesma direção. Bloqueia quem é filho de `obj_solid`.
- Frente (`rm_front`): estrada de pedras embaixo, mato inquebrável nos lados, cerca em cima (na 2ª linha, ele mudou de lugar). Não dá pra ir além da casa.
- Casa: 11x6 bloquinhos por dentro, com UMA fileira só de parede em volta. Todas as paredes são o `obj_wall_top` (`spr_wall_top`); o `obj_wall_side` e o `spr_wall_side` deixaram de existir. Embaixo, porta da frente no meio e uma janela de cada lado, como na fachada. Em cima, alinhadas com elas: janela na esquerda e porta dos fundos na direita (ele vê o poço pela janela, diário 3). Do lado de fora das paredes aparece um pouco do quintal e da frente (cerca, mato, pedrinhas), montado por ele: aprovado.
- **Nada se mistura:** o chão (filhos de `obj_ground`: graminha, pedras, piso) some enquanto tem algo em cima (player, móvel, casa, save) e volta quando sai. É a estética que ele quer: crua, sem polimento. O mato cortado (Passo 6) também será filho de `obj_ground`, e o jogo tem que lembrar que foi cortado.
- Quintal (`rm_garden`): a casa aparece embaixo, só o telhado (`obj_house_back`), com a porta em cima, um pouco pra direita. Poço, árvores e casa na árvore entram aqui.
- **Trilha** (`obj_trail`, `spr_trail`, chão): caminho bem sutil, só uns pixelzinhos, 1 de largura e muito falhado, pulando bloquinhos. Guia o player e se divide em bifurcações. Só nas telas que ele achar necessário. No quintal, ele trocou as pedrinhas da porta até o poço por trilha: as pedrinhas (`spr_path`) ficam só na frente da casa. Na frente não tem trilha. Na casa na árvore, o lado que sobe continua na próxima tela de cima, quando ela existir.

**Mundo aberto (decidido por ele em 31/12/2026).** As telas de fora se encaixam como monitores lado a lado: sai pela borda de uma, aparece na mesma altura na outra. Nada de mato fechando as bordas; lado sem tela só não deixa passar, por enquanto. A cerca é contínua, "infinita" pros dois lados, e é o limite de baixo. Quintal: poço no centro da casa, árvores dos lados. Casa na árvore: tela de CIMA do quintal, num corredor natural de árvores. A biblioteca fica no OESTE, como no livro. O tamanho e o mapa do mundo NÃO estão decididos: é grande, e entre um lugar importante e outro tem telas só de floresta, vazias, pro player até se perder. As telas novas entram conforme a história pede. **Regra das bordas (dele, 02/01/2027):** numa borda por onde dá pra passar pra outra tela, não pode ter NADA que bloqueia (árvore, NPC, obstáculo), nem do lado de cá nem no lugar onde ele chega. Perto da borda pode. Árvores não encostam uma na outra. Troca de tela é corte seco, igual no Woodland (conferido quadro a quadro no vídeo, até no farol).

**CONTINUIDADE (muito importante pra ele, 02/01/2027).** Uma tela começa exatamente de onde a outra parou: trilha, pedrinhas, cerca, mato, e o que se vê do lado de fora das portas. O robô confere isso e lista as "pontas" que esperam a próxima tela (ex.: a trilha da casa na árvore sai por cima em x 108). Se ele ou o Claude errar, avisar.

**O que ele fala de quantidade de telas e posição é só exemplo. Se não bater com o livro, vale SEMPRE o livro.**

**Mesa** (`obj_table`). Variável `dinner`: desligada = `spr_table` (sem pratos, de manhã); ligada = `spr_table_dinner` (jantar servido, no fim do dia). FALTA programar, junto com a cena do jantar: ao interagir, menino e mãe ficam um em cada ponta, de frente, e o player trava até o jantar acabar. No jantar 2 a história pede só 1 prato (a mãe não come): perguntar.

**Save.** UM por dia, com o relógio na metade. Brilhinho, depois ícone, num lugar sorteado dentro de um RAIO de 7 bloquinhos do player (`SAVE_DISTANCE`, contados andando), em chão livre onde dá pra chegar. **Nunca nos bloquinhos da borda da tela**, nem atrás de árvore. Passou por cima: grava e mostra "Game saved.". Trocou de tela sem pegar: aparece de novo perto dele. Abrir o jogo a partir do save entra junto com o menu.

**Balão de fala** (`scr_dialogue`, `dialogue_start([line("quem", "texto", treme)])`):
- Claro com letra escura, moldura com risquinhos, cantos arredondados. 2 linhas de 18 letras. O que não cabe continua no próximo balão. Palavra nunca é cortada.
- Um personagem por balão. Menino na esquerda, os outros na direita. Rosto embaixo.
- 17 letras por segundo. Balão de "..." = hesitação, 1 ponto a cada 0,22 s.
- Setinha pula 1 pixel, e a moldura some no espaço dela.
- Tremor BEM leve do balão e do cenário em momentos de emoção: até 2 pixels do monitor (`SHAKE_SIZE`), não do jogo. O painel não treme.
- Player na parte de cima da tela: o balão vai pra baixo. Preferir cobrir o cenário em vez do player. Se não tiver jeito e cobrir ele, tudo bem: NÃO criar regra nem exceção só pra isso. Rosto nunca troca de lado.
- Diários e matérias: nome no lugar do rosto. Diário do menino: tela toda escura, sem painel, caixa bem grande (8 linhas de 25 letras). Diário do prefeito: balão normal, porque é na gameplay.
- Letras: sprite `spr_font`, desenhado pelo Claude no estilo do Woodland (a licença da fonte original não foi confirmada).
- Todo o texto do jogo é em INGLÊS, com algumas palavras de época, sem exagero.

**Onde ficam as falas (pedido dele, vale sempre).** TODAS as falas do jogo ficam no script `scr_story` (pasta Scripts), uma função por cena, com título. Nunca escrever fala em outro lugar. Ele mesmo edita ali: antes de mexer nesse arquivo, ler a versão dele e NUNCA sobrescrever. Em toda entrega com fala, dizer em qual script e função ela está.

**História** (`scr_state`). `story_set("nome")` marca que algo aconteceu, `story_done("nome")` pergunta. Vai junto no save. `global.cutscene` = cena acontecendo, o player não anda. Porta trancada: variável `need` da `obj_door`. NPC anda com `walk_path`. `SKIP_OPENING` no `scr_config` pula a abertura, pra testar.

**Bloqueios.** Tentar algo antes da hora mostra o que falta e aponta a direção. Na segunda conversa, o NPC repete só a última frase.

**Sinal de conversa.** TODO NPC tem uma setinha (`spr_talk`, igual à do balão, pequena, subindo e descendo) em cima da cabeça, sem o fundo do cenário só onde ela está, enquanto o player ainda precisa falar com ele. Falou, some. Volta só quando ele tiver assunto novo. Coisas da história (poço, casa na árvore) usam a MESMA setinha, do mesmo jeito: aparece ao entrar na tela e some depois da primeira vez. Posição: `arrow_x` e `arrow_y` no Create do objeto.

**Animação parada (de propósito).** O menino, a mãe e todos os NPCs ficam animados mesmo sem andar (2 quadros, 2 por segundo). Não mudar.

**NPCs andando.** A mãe leva 13 quadros por bloquinho (`NPC_MOVE_TIME`), um pouco mais devagar que o menino (11). Só a mãe tem 4 sprites (como o player), e tem colisão parada e andando. Os outros têm menos: só se mexem no final e durante as tarefas deles.

**Tela de item.** Sprite maior e detalhado, nome e dica de uso.

**Barra estilo Undertale.** Risco que vai e volta, apertar espaço no meio. Só na porta do escritório, no lugar da Edith e nas tábuas do poço. Errou, tenta de novo.

**Mato.** `obj_bush` quebra com a espada (Passo 6), 50% de chance de soltar um coração. `obj_bush_hard` nunca quebra, é pras bordas. Os dois usam o MESMO sprite, `spr_bush`, por decisão dele.

**Inimigos.** Ratos da Rosa e criaturas nos túneis, fáceis. Andam numa área de 6x6. Perseguem quem entra, desistem quando sai.

**Lampião.** Basta estar no inventário: ilumina sozinho, porque o player luta nos túneis. Até 2 bloquinhos: tudo visível. Até 4: quadriculado. Depois: escuro. Não acaba.

**Túneis.** Buracos e flechas que saem da parede. "Ouch! That hurts." só na primeira vez.

**Cutscenes.** O player não controla. Barras pretas, movimento lento, sprites do jogo e quadros especiais do usuário.


## 8 e 9. A HISTÓRIA
1864. Um menino pobre de uns 10 anos se muda com a mãe pra uma casa barata, construída em cima da casa queimada do médico (1824). O prefeito matou a família por inveja e dívida, trancou os 4 numa caixa, jogou no poço e queimou a casa. 4 dias, uns 60 minutos. Cena por cena: `docs/roteiro-jogo.md`.
- **Jogo:** sem narrador, sem detalhe que não dá pra mostrar. **Livro:** os detalhes todos. O jogo não depende do livro.
- **Roteiro = guia, igual de filme.** Na hora de cada cena, mostrar só as falas dela. Ele muda o jeito de escrever, não o sentido. Salvar a versão dele e só então programar. Só entram no código as frases que ele já aprovou.


## 10. PLANO DA PARTE 1
Um passo por vez. Só passar pro próximo quando o usuário disser que o atual funciona.
1. ANDAR e sistemas (fala, painel, relógio, save): feito e aprovado.
2. CASA: frente, casa e quintal dos fundos, portas, troca de ambiente. Feito e aprovado, faltam os desenhos dele.
3. MÃE: abertura, chegada, conversa em casa. Feito e aprovado.
4. QUINTAL: poço, lanterna, colisão das árvores, troca de tela. Feito e aprovado, faltam os desenhos dele.
5. STICKS: coleta, tela de item, bloqueio e conserto da escada.
6. ESPADA: casa na árvore por dentro, espada, mato, coração com 50% de chance.

Duas casas diferentes: a CASA do Passo 2 é onde ele mora. A CASA NA ÁRVORE fica no quintal. A cutscene de abertura fica por último.
Room1 é só teste. O objeto `obj_test` tem teclas de teste (T, H, J, K, I, L): apagar quando não precisar mais.


## 11. AINDA EM ABERTO
Não decidir sozinho. Quando chegar a hora, dar uma sugestão e perguntar:
- O nome do jogo e os nomes finais dos personagens.
- Qual criatura vive nos túneis e quantos golpes os inimigos aguentam.
- Quantos passos a Rosa e a Edith mandam dar, e o caminho dos túneis.
- Pra onde o player volta quando morre, e onde ficam os baús de vida.

Ideia solta dele (NÃO é decisão): interior da casa na árvore com poucas coisas, a espada e uns brinquedos, talvez dando pra interagir com um.


## 13. PRINCÍPIOS DA HISTÓRIA (pedidos pelo usuário, valem sempre)
A lore carrega o jogo. O objetivo é uma história simples, com coração, que fique na memória.
- **Tudo tem um porquê.** Nada solto só porque é legal: se um objeto está ali, alguém deixou, e isso importa pra lore. Ao criar qualquer peça, fala ou missão, responder: quem deixou isso aqui e o que isso conta?
- **Diálogo vale tanto quanto a gameplay.** As falas contam a história junto com o jogo e criam laço com os NPCs.
- **Ecossistema.** As missões se ligam entre si. Pelo menos uma vez, o player acha por acaso, na missão de um NPC, o que outro NPC perdeu bem antes. Ele precisa LEMBRAR de quem é e do caminho de volta, e a troca libera algo necessário pra avançar. O jogo não avisa de quem é. (Quem, onde e o quê: em aberto.)
- **As ligações precisam ficar claras** pro usuário e pra quem joga.
- **O protagonista tem personalidade**, mostrada nas falas dele e nas conversas com a mãe. (Qual: em aberto. O usuário citou medroso, curioso, brincalhão, infantil, chato.)
- **O mundo responde a pequenas interações**.


## 14. PLACAR: O QUE ELE APROVOU E O QUE NÃO QUER
**Aprovado:** tudo que está nas seções 5 e 7; a outra criança do médico ser uma menina menor que o Henry; a narração do primeiro livro; "..." nas pausas, no jogo e no livro; falas de bloqueio; Edith no poço no final; praticamente todos os diálogos do livro no jogo; a conversa de anotar os passos (fim do dia 3); quem esqueceu volta na Edith; bullying contado como segredo pra mãe, que já sabia pela escola.
**Não quer:** diário do menino poético ou bem escrito demais; escurecer ao passar pela porta; ver o chão através dos sprites; andar com quadro no meio; tremor forte; peça vazia e muita variação de peças; azul, verde ou âmbar; narrador no jogo; relógio de tira; relógio girando pra trás; mais de um save por dia; reacender a vela no fogão dentro do jogo; ratos vindos do buraco do menino ou atacando as abelhas; bullying na cena do buraco; Tom com a cadeira no jogo; o jogo repetir os passos no poço; diálogo inteiro repetido; balão grande; arte feita pelo Claude além da interface; mudança grande sem ele confirmar; livro com cara de robô ou de IA. Ver também a seção 8 do rascunho.
**Era só exemplo dele:** "and finally", "vai comer / yes mom", estrela do save.

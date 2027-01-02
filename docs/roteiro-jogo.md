# Garden Secrets: roteiro do JOGO

**Como usar:** é um guia, igual roteiro de filme. Todas as falas daqui vão ser usadas, inclusive os rascunhos e a conversa de anotar os passos. O usuário vai reescrever cada uma do jeito dele, SEM mudar o sentido, na hora de fazer a cena. Ao chegar numa cena: mostrar pra ele só as falas dela, esperar a revisão, salvar aqui a versão dele e aí programar. Não pedir pra ele ler o roteiro inteiro.
O que ficou de fora do jogo (gestos, cadeira do Tom, "ar puro") CONTINUA no livro.

Só o jogo. **O livro é separado:** ele tem mais detalhes e pode ser diferente.
Guarda os diálogos e as fases combinados em 29/12/2026. Vale por cima de `historia-rascunho.md` quando discordar.
O usuário vai reescrever as falas. **Não corrigir o que ele escrever.**

Etiquetas:
- **[APROVADO]** ele leu e gostou, ou ele mesmo pediu assim.
- **[RASCUNHO]** a ideia é dele, mas a frase é do Claude e ele ainda não comentou.
- **[A ESCREVER]** a cena está decidida, e a fala ainda não existe.


## 1. Regras das falas
- Tudo em inglês. Algumas palavras dos anos 1800, sem exagero.
- Balão de 2 linhas, até 18 letras por linha. Se passar, o mesmo personagem continua no próximo balão. Nunca cortar palavra.
- Um personagem por balão, em turnos. Menino à esquerda, NPC à direita.
- **Pausa ou hesitação = um balão só com `...`** Os pontos são digitados um por um, bem mais devagar que o texto normal, pra dar pra perceber que ele está hesitando.
- Ação aparece entre asteriscos: `*points at head*`.
- Pensamento importante ou lembrança aparece como fala entre aspas.
- Sem narrador. A história chega pelos diálogos, pelas anotações e pelo diário do fim do dia.
- Balão e cenário tremem de leve em momento de emoção: zumbido na casa da Rosa, medo no buraco da Edith, pedra no machado do Walter.
- Diário: tela toda escura, sem painel, só o balão.
- **Tudo que o menino ESCREVE (todos os diários dele) é simples, como criança de 10 anos**: "I asked for help, but nobody listened to me", e não "I asked for help. No one listened." Os diários 1, 2, 3 e o final ainda estão no jeito antigo: reescrever e mostrar pra ele quando chegar a cena. O final tem que combinar com a abertura (algo como "Somebody asked for help and I listened.").
- **Segunda conversa:** o NPC repete só a última frase, o pedido. Nunca o diálogo inteiro.


## 2. Bloqueios
Servem pra apontar uma direção ou missão.

| Lugar | Falta | Primeira vez | Quando volta |
|---|---|---|---|
| Escada da casa na árvore | 8 sticks | It's broken. Maybe I could mend it with some sticks. | Maybe I could mend it with some sticks. |
| Mato alto | Espada | I need something to cut through this. | igual |
| Tom | Óculos | Find my spectacles, and I'll show you the library. I'll tell you all I know. | I need my spectacles. |
| Edith, antes de cavar | Pá | a conversa dela | I need a shovel. |
| Túnel | Lampião | a conversa do dia 3 | I need a light. |
| Porta do escritório | Machado | It's locked. I need something to break it down. | igual |
| Tábuas do poço, antes da hora | - | Not yet. I don't know what's down there. [RASCUNHO] | igual |
| Caixa | Chave | I need a key. | igual |

As falas sem etiqueta: [APROVADO].


## 3. As fases, dia por dia, com as falas
Regra do usuário: **praticamente todo diálogo do livro entra no jogo**, menos o que depende de detalhe impossível de mostrar.
As falas abaixo são a primeira versão em inglês, tiradas do livro: **[RASCUNHO]**, a não ser que diga [APROVADO]. O usuário reescreve depois. Cada fala vira um ou mais balões de 2x18 letras.
**Só programar a fala de uma cena quando chegar o passo dela.**

### Abertura
Cena decidida pelo usuário em 30/12/2026. [APROVADO] em 30/12/2026. Estão no jogo, no script `scr_story`: se ele mudar lá, vale a versão de lá.

**Tela preta** (caixa grande do diário). Escrito por uma criança de 10 anos: frase simples e corrida, nada poético.
> My Diary: I asked for help, but nobody listened to me.
> My Diary: Then we moved to a new town and a new house. Mom says it will be good for us. She says that all the time.

**Chegada, na frente da casa.** O caminho de pedras fica entre os dois: menino na esquerda, mãe na direita, na metade entre a estrada e a casa. A conversa abre sozinha. A mãe se infantiliza um pouco pra animar o filho; o menino acha tudo ruim.
> Mom: Do you smell that? It's fresh air!
> Boy: It stinks.
> Mom: ...
> Mom: You're going to make new friends...
> Mom: And you'll have so much room to play!
> Boy: Really?
> Mom: Yes, I promise. You'll love it!
> Boy: ...
> Boy: At least it has a nice garden.
> Mom: That's the spirit! Let's go in!

A mãe entra na casa sozinha, rapidinho, e só então o player anda. (O "Grab the other end" e o preço da casa ficam só no livro.)

### Dia 1
**Casa.** A mãe está do lado da mesa, com a setinha na cabeça.
> Mom: Hey! Curious about the garden, huh?
> Boy: ...
> Mom: Go explore! Maybe you'll find something.
> Boy: Find something? Like what?
> Mom: A treasure! *laughs*
> Boy: Okay...
> Mom: Just don't go too far. Love you!
> Boy: Okay. Love you, Mom.

Falar de novo (sem setinha):
> Mom: Just don't go too far.

Porta do jardim, antes de falar com ela:
> Boy: I have to ask Mom first.

**Poço** (a lanterna fica pendurada nos braços dele)
> Boy: A well. Somebody nailed it shut.
> Boy: The lantern hasn't been lit in years.
> Boy: I'm not afraid of a well.
> Boy: ...

Olhar de novo:
> Boy: I'm not afraid.

**Jarra no quintal**
> Boy: A jar. It smells of honey.
> Boy: It's not mine.

**Casa na árvore**
> Papel: Everything in here belongs to Henry. KEEP OUT.
> Boy: Sorry, Henry. I'm already in.
> Boy: I'll borrow the sword. I'll give it back.

**Walter**
> Walter: It's blunt.
> Boy: Me?
> Walter: The axe.
> Walter: I had a whetstone. It's gone. Things go missing out here. Always at night.
> Boy: Someone steals them?
> Walter: I said they go missing. What I think, I keep to myself. I spoke too much once.
> Boy: You live here alone, sir?
> Walter: Folks don't listen much out here. That's why I like it. In town they don't listen either. They just pretend.
> Walter: Ask Rosa if she's seen it. Follow the stumps.
> Boy: Who's Rosa?
> Walter: ...
> Walter: She keeps the bees.
> Walter: Leave the stumps, and the forest sends you back.
> Boy: Forests don't do that.
> Walter: Go on, then.

Quando ele se perde pela primeira vez:
> Boy: Fine. I get it.

**Árvore caída**
> Boy: Something's shining under there. It's not mine either.

**Rosa**
> Rosa: A whetstone? No, my angel. I lost something myself.
> Rosa: Well. I dropped it. I was carrying honey cookies, I heard a noise, and I ran like a little girl.
> Boy: A jar? A big glass one?
> Rosa: Yes!
> Boy: I'll be right back.

Com a jarra devolvida:
> Rosa: Let me tell you a secret. Don't think me mad.
> Boy: I won't.
> Rosa: There's a place near your yard where the ground makes a noise. Like crying.
> Rosa: Whatever cries is hungry, isn't it? So I leave cookies. The next day, they're gone.
> Boy: An animal?
> Rosa: That's what I tell myself.
> Rosa: But they've been sitting there for days. Maybe they went bad. Maybe it got tired of them. Maybe it...
> Rosa: ...
> Rosa: (os passos, a partir da casa na árvore)
> Boy: Did you know Henry?
> Rosa: ...

(zumbido mais alto, tudo treme de leve)
> Rosa: The doctor's boy. They lived where you live now. There was a fire, forty years ago.
> Rosa: I saw the lantern go out BEFORE it. The doctor never put it out. It told folks he was home.
> Boy: Did you tell anyone?
> Rosa: I told everyone.

**Jantar 1** [APROVADO no rascunho da história]
> Mom: I know it's not much.
> Mom: It was your grandma's favorite.
> Boy: Grandma liked this?
> Mom: She had a big heart. And no teeth.
> Mom: I read that a family lived here once. A doctor.
> Boy: What happened to them?
> Mom: There's a library west of here. Maybe they know.
> Mom: Now eat. It's getting cold.
> Boy: It was already cold.

**Diário 1** (sutil: mudança, saudade do pai, o que ficou pra trás; não falar da morte)
> My Diary: We left the clock behind. I still listen for it.
> My Diary: This house is too quiet. Dad would have fixed that.

### Dia 2
**A voz** (balão treme de leve; NÃO falar do bullying aqui)
> Boy: See? Nothing. It's just dirt. Dirt doesn't...
> Edith: Help?
> Boy: ...
> Edith: Can somebody listen to me?
> Boy: I can. I'm listening.
> Edith: ...
> Edith: My shovel broke. I can't get out. I need a shovel.
> Boy: I don't have a shovel. I have cookies.
> Edith: Honey. They're hers. I thought she gave up on me.
> Boy: She thought you got tired of them.
> Edith: I took this from someone up there. To sharpen my shovel. Tell them I'm sorry.

**Walter, com a pedra**
> Walter: Where did you find it?
> Boy: Someone said sorry.
> Walter: ...
> Walter: I used to make furniture. One night the mayor came himself. He wanted a box. Strong. With a lock.
> Walter: I asked what size.
> Walter: ...
> Walter: "For four people."
> Walter: He laughed. Said it was for papers. Three days later, the doctor's house burned. Him, his wife and two children.
> Boy: Four.
> Walter: Four.
> Walter: I told the whole town. They heard every word. They just didn't believe me. So I live out here.
> Boy: I believe you.
> Walter: ...

(golpe; aparece o tronco partido)
> Walter: Take it. I don't know what you'll need it for. But you look like someone who will.

**Tom**
> Tom: Good morning!
> Boy: That's a pillar, sir.
> Tom: Ah! Pardon me. Tom. I'm a researcher. I lost my spectacles.
> Boy: What do you research?
> Tom: The fire. The doctor's house. I tripped on a fallen tree in the forest, and now the world is soup.
> Tom: Find my spectacles, and I'll show you the library. I'll tell you all I know. [APROVADO]
> Boy: Don't move.
> Tom: I couldn't if I tried.

Com os óculos:
> Tom: You're much smaller than your voice.

Na porta da biblioteca:
> Tom: Are you all right?
> Boy: ...
> Boy: It's just a library. It has windows. It's fine.

**As 4 matérias** (`Unpublished Research`)
> Part 1: The doctor never charged the poor. While his lantern was lit, anyone could knock.
> Part 2: The house burned until morning. No one knows how it began.
> Part 3: They searched the ashes for three days. They found no one.
> Part 4: The next morning, someone had the well boarded up.
> Boy: Why board up a well after a fire?
> Tom: I asked the newspaper that. They sent all four back. The mayor was well loved, they said.
> Tom: He's dead now. They still won't print it.

**Depois do puzzle da ordem dos fatos**
> Boy: ...
> Tom: It wasn't an accident.
> Tom: Who told you about the box?
> Boy: Walter. The woodcutter.
> Tom: He knocked on my door once. Years ago. I was busy writing about how no one listens to me.
> Tom: ...
> Tom: I didn't open it.
> Tom: That door was the mayor's office. No one has the key.
> Boy: Tomorrow.

**Jantar 2** (o segredo)
> Mom: You went to a library? Alone?
> Boy: It had windows.
> Mom: ...
> Boy: Mom? Can I tell you a secret?
> Boy: At my old school, some boys locked me in a room. I asked for help. No one came.
> Mom: ...
> Mom: I know. The school wrote to me.
> Boy: You knew?
> Mom: I should have told you. I'm so sorry.
> Boy: ...
> Boy: You're not eating.
> Mom: I'm not hungry.

**Diário 2** [a frase é do rascunho aprovado]
> My Diary: Mom wasn't hungry again. I left her a cookie. In the morning it was gone.

### Dia 3
**Escritório** (barra estilo Undertale na porta)
> Boy: A shovel! That's all she needs.
> Boy: ...
> Boy: There's a stain on it.

**Diário do prefeito** (cita a Edith antes de a gente conhecer ela)
> The Mayor's Diary: They tip their hats to the doctor. To me, only when I make them.
> The Mayor's Diary: I owe him more than this town is worth. He never asks for it. That is what I can't forgive.
> The Mayor's Diary: I ordered a box. The carpenter asked what for. No one will believe him.
> The Mayor's Diary: It is done. His lantern was still lit. I put it out myself.
> The Mayor's Diary: They cried on my shoulder. I let them.
> The Mayor's Diary: The old tunnels are still there. (as direções) Mind the walls. They still shoot.
> The Mayor's Diary: Edith knows. I saw her with this book. If she finds the key, I will
> Boy: ...
> Boy: You will what?
> Boy: The last page is torn out.

A frase cortada precisa do OK do usuário ("and finally" foi só exemplo dele).

**Cavar o lugar da Edith** (barra estilo Undertale) [APROVADO]
> Edith: Come down, child.
> Boy: ...
> Boy: It's too dark for me. I need a lantern. Or a candle.
> Edith: ...
> Edith: Maybe where there are bees.
> Boy: I know! I'll be right back.
> Edith: I'll wait. I'm good at that. [RASCUNHO]

**Rosa e os ratos** (ratos de esgoto, infernizam ELA há tempos; não são as abelhas, nem vieram do buraco)
> Rosa: Stay back, my angel! Sewer rats. They've plagued me for ages.
> Rosa: They leave the bees alone. It's me they want. Will you help me?
> Boy: Stand behind me.

Depois da luta:
> Boy: I need a light. For a very dark place.
> Rosa: ...
> Rosa: Careful. This candle is short. Enough to go, and to...
> Boy: To come back?
> Rosa: For whatever it takes, my angel. [APROVADO]

(No caminho, dá pra ver o Tom na cabana do Walter, só ouvindo.)

**Túneis**
> Boy: It's just a hallway. A hallway with no windows.
> Boy: Ouch! That hurts. (só na primeira vez)

**Edith cara a cara**
> Edith: You're a child. Just a child.
> Boy: Ten. And a half.
> Boy: You're the mayor's wife?
> Edith: Ex-wife. [APROVADO]
> Boy: Ex? Why?
> Edith: I found his diary. I read it all. I tore out the last page, took the key, and hid where no one would look.
> Boy: But he's already dead. Why are you still scared?
> Edith: ...
> Edith: I'm not scared. I'm ashamed. [APROVADO]
> Edith: They never left. The doctor, his wife, the children. They're in the well. Inside the box.
> Edith: At night I hear them asking for help.

**A página** [APROVADO; é um recado pro JOGADOR anotar de verdade; o jogo não mostra os passos em outro lugar]
> (ele lê os passos e solta a página; não vira item)
> Edith: You might wanna write that down.
> Boy: ...
> Boy: Write it down?
> Boy: \*points at head\*
> Boy: The best notes are in here.

Se esquecer e voltar nela:
> Edith: I'll say it one more time.
> Edith: (só os passos; em aberto)

A conversa acontece no fim do dia 3, e os passos são usados no dia 4.

Antes de sair:
> Edith: There's a new house by the well. Do you know who lives there?
> Boy: ...
> Boy: Me.

**Jantar 3** [APROVADO no rascunho da história]
> Boy: Why was this house so cheap?
> Mom: They found burned stones under the floor.
> Boy: And you bought it anyway?
> Mom: It was the only door that opened.
> Boy: If someone needs help, but it's scary...
> Mom: Then they're scared too.

**Diário 3**
> My Diary: I can see the well from my window. I know who is in there.

### Dia 4
**Manhã** [APROVADO]
> Boy: Mom? If I need you, will you hear me?
> Mom: I always hear you.

**A chave** (seguir os passos e cavar)
> Boy: It's so small.

**O poço** (barra estilo Undertale nas tábuas, 3 acertos; ele acende a lanterna com o lampião, que continua aceso)
> Boy: "For whatever it takes," huh? [APROVADO]

Rosa, Walter, Tom e por último a Edith andam até o poço e ficam em volta. A mãe não.
> Rosa: Is the doctor's light on?
> Walter: It is. Look.
> (voz do poço): Help... Can somebody listen to us?
> Boy: I can! I'm listening! I'm coming!

(Quem fala as duas primeiras: em aberto. Animação dele descendo e fade.)

**A caixa e o Henry**
> Boy: Hello, Henry.
> Boy: I went into your house. I know I wasn't supposed to.
> Boy: And I borrowed this. I said I'd give it back.
> Henry: ...
> Boy: ...
> Boy: Thank you.

A espada fica com o menino. As quatro luzes sobem.

**Final** [APROVADO]
> My Diary: Someone asked for help. I listened.

Outra noite: ele acende a lanterna de novo. fade, "Garden Secrets", créditos.

### Conversas do livro que NÃO entram no jogo
- Tom calçando a porta com a cadeira ("It sticks").
- O bullying contado no buraco da Edith (foi pro jantar 2).
- Mãe na estrada falando do "ar puro" (acontece antes de o jogo começar; fica no livro).
- "Then eat before it warms up" e outras piadas que dependem de gesto ou prato.
- As duas velas e os fósforos (agora é um lampião só).


## 4. Aviso de item e save
- Tela de item: sprite maior, nome e dica. Ex.: "You got Walter's axe!" / "It can break wooden things." [RASCUNHO]
- Save: um por dia, no meio, com o símbolo no lugar do rosto: "Game saved." [APROVADO]

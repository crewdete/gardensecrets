// ============================================================
// TODAS AS FALAS DO JOGO FICAM AQUI
//
// Pra mudar uma fala: troca só o texto que está ENTRE ASPAS.
//   line("mom", "Muda só esta parte"),
//
// - "mom", "boy", "my_diary" = quem fala. Não mudar.
// - Pra tirar uma fala: apaga a linha inteira.
// - Pra pôr outra: copia uma linha, cola embaixo e muda o texto.
// - Toda linha termina com vírgula.
// - "..." = hesitação, os pontos aparecem devagar.
// - Pra tremer de leve: line("boy", "Oh no!", true),
// - Texto grande continua sozinho no próximo balão.
// - Só letras sem acento (o jogo é em inglês).
// - Aspas dentro da fala: usar ' em vez de "
// ============================================================


// ---------------- ABERTURA: tela preta, diário ----------------
function story_opening() {
	return [
		line("my_diary", "I asked for help, but nobody listened to me."),
		line("my_diary", "Then we moved to a new town and a new house. Mom says it will be good for us. She says that all the time."),
	];
}


// ---------------- CHEGADA: na frente da casa ----------------
function story_arrival() {
	return [
		line("mom", "Do you smell that? It's fresh air!"),
		line("boy", "It stinks."),
		line("mom", "..."),
		line("mom", "You're going to make new friends..."),
		line("mom", "And you'll have so much room to play!"),
		line("boy", "Really?"),
		line("mom", "Yes, I promise. You'll love it!"),
		line("boy", "..."),
		line("boy", "At least it has a nice garden."),
		line("mom", "That's the spirit! Let's go in!"),
	];
}


// ---------------- DIA 1: a mãe, dentro da casa ----------------
function story_mom_day1() {
	return [
		line("mom", "Hey! Curious about the garden, huh?"),
		line("boy", "..."),
		line("mom", "Go explore! Maybe you'll find something."),
		line("boy", "Find something? Like what?"),
		line("mom", "A treasure! *laughs*"),
		line("boy", "Okay..."),
		line("mom", "Just don't go too far. Love you!"),
		line("boy", "Okay. Love you, Mom."),
	];
}

// Falar com ela de novo
function story_mom_day1_again() {
	return [
		line("mom", "Just don't go too far."),
	];
}


// ---------------- PORTA DO JARDIM, antes de falar com a mãe ----------------
function story_garden_locked() {
	return [
		line("boy", "I have to ask Mom first."),
	];
}

// ---------------- POÇO, no jardim ----------------
function story_well() {
	return [
		line("boy", "A well. Somebody nailed it shut."),
		line("boy", "The lantern hasn't been lit in years."),
		line("boy", "I'm not afraid of a well."),
		line("boy", "..."),
	];
}

// Olhar o poço de novo
function story_well_again() {
	return [
		line("boy", "I'm not afraid."),
	];
}


// ---------------- ESCADA DA CASA NA ÁRVORE, quebrada ----------------
function story_ladder_broken() {
	return [
		line("boy", "It's broken. Maybe I could mend it with some sticks."),
	];
}

// Olhar a escada de novo
function story_ladder_again() {
	return [
		line("boy", "Maybe I could mend it with"),
		line("boy", "some sticks."),
	];
}

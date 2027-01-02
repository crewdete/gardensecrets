#!/bin/bash
# O ROBÔ: testa o jogo numa cópia, sem mexer no projeto nem no save do usuário.
#   1. continuidade: uma tela começa de onde a outra parou (continuidade.pl)
#   2. cada bloquinho, nas 4 direções, em todas as telas
#   3. joga sozinho segurando teclas: teletransporte, parede, saída errada, conversa, save
#   4. jogos novos do zero, com a abertura e a porta trancada
# Uso (Git Bash): bash tools/robo/testar.sh [quadros]
# As telas novas precisam entrar em T_rooms e na tabela de saídas, no robo_create.gml.

AQUI="$(cd "$(dirname "$0")" && pwd)"; REPO="$(cd "$AQUI/../.." && pwd)"
COPIA="$(cygpath "${LOCALAPPDATA:?}")/Temp/gardensecrets-robo"
DADOS="$(cygpath "$LOCALAPPDATA")/gardensecrets"
RUNNER="/c/ProgramData/GameMakerStudio2/Cache/runtimes/runtime-2024.4.1.201/windows/x64/Runner.exe"
QUADROS="${1:-300000}"; FALHOU=0

perl "$AQUI/continuidade.pl" "$REPO/gardensecrets" || FALHOU=1

rodada() { # $1 = 1: jogos novos do zero
	rm -rf "${COPIA:?}"; mkdir -p "$COPIA/tools"
	cp "$REPO/tools/compilar.sh" "$COPIA/tools/"; cp -r "$REPO/gardensecrets" "$COPIA/"
	local G="$COPIA/gardensecrets"
	[ "$1" = 1 ] || sed -i 's/SKIP_OPENING false/SKIP_OPENING true /' "$G/scripts/scr_config/scr_config.gml"
	printf '\n#macro T_FULL %s\n#macro T_MAX %s\n' "$1" "$QUADROS" >> "$G/scripts/scr_config/scr_config.gml"
	sed -i 's/"save.json"/"robo.json"/' "$G/scripts/scr_save/scr_save.gml"
	# teclas de mentira: nada é digitado de verdade no computador
	sed -i 's/keyboard_check_pressed/tk_pressed/g;s/keyboard_check(/tk_check(/g;s/keyboard_clear/tk_clear/g' "$G"/objects/obj_player/*.gml "$G"/objects/obj_dialogue/*.gml "$G/scripts/scr_dialogue/scr_dialogue.gml"
	cat "$AQUI/robo_script.gml" >> "$G/scripts/scr_state/scr_state.gml"
	cat "$AQUI/robo_create.gml" >> "$G/objects/obj_game/Create_0.gml"
	cat "$AQUI/robo_draw.gml" >> "$G/objects/obj_game/Draw_77.gml"
	bash "$COPIA/tools/compilar.sh" || { FALHOU=1; return; }
	rm -f "${DADOS:?}/p2.txt"
	timeout 280 "$RUNNER" -game "$(cygpath -w "$LOCALAPPDATA/Temp/gardensecrets-build/out/data.win")" > "$COPIA/log.txt" 2>&1
	if [ -f "$DADOS/p2.txt" ]; then
		cat "$DADOS/p2.txt"; echo; grep -q "^ERROS: 0$" <(tail -1 "$DADOS/p2.txt"; echo) || FALHOU=1
	else
		echo "O robô não terminou:"; grep -i -A8 "error" "$COPIA/log.txt" | head -20; FALHOU=1
	fi
	rm -f "${DADOS:?}/p2.txt" "${DADOS:?}/robo.json"
}
rodada 0
rodada 1
rm -rf "${COPIA:?}"
[ $FALHOU = 0 ] && echo "TUDO CERTO" || echo "TEM PROBLEMA"
exit $FALHOU

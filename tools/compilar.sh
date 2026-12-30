#!/bin/bash
# Compila o jogo pra achar erros, sem abrir a janela dele.
# Usa sempre a mesma pasta e apaga a compilação anterior: só existe uma por vez.
# Uso (Git Bash): bash tools/compilar.sh

REPO="$(cd "$(dirname "$0")/.." && pwd -W)"
RUNTIME="C:/ProgramData/GameMakerStudio2/Cache/runtimes/runtime-2024.4.1.201"
BUILD="$(cygpath -m "${LOCALAPPDATA:?}")/Temp/gardensecrets-build"

# Pasta do usuário do GameMaker que tem a licença
LICENCE="$(ls "${APPDATA:?}"/GameMakerStudio2/*/licence.plist 2>/dev/null | head -1)"
if [ -z "$LICENCE" ]; then
	echo "Licença do GameMaker não encontrada. Abre o GameMaker e faz login."
	exit 1
fi

rm -rf "${BUILD:?}"
mkdir -p "$BUILD/cache" "$BUILD/temp" "$BUILD/out"

"$RUNTIME/bin/igor/windows/x64/Igor.exe" \
	--project="$REPO/gardensecrets/gardensecrets.yyp" \
	--rp="$RUNTIME" \
	--user="$(cygpath -m "$(dirname "$LICENCE")")" \
	--cache="$BUILD/cache" --temp="$BUILD/temp" \
	--of="$BUILD/out/gardensecrets.win" --tf="$BUILD/out/gardensecrets.zip" \
	--runtime=VM -- Windows PackageZip > "$BUILD/log.txt" 2>&1
RESULT=$?

grep -iE "error|exception|failed" "$BUILD/log.txt"
[ $RESULT -eq 0 ] && echo "COMPILOU" || echo "FALHOU (código $RESULT). Log: $BUILD/log.txt"
du -sh "$BUILD"
exit $RESULT

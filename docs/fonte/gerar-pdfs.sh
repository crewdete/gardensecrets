#!/bin/bash
# Gera os PDFs do dossiê e do livro (português e inglês) com o Edge. Uso (Git Bash): bash docs/fonte/gerar-pdfs.sh
cd "$(dirname "$0")" || exit 1
AQUI="$(pwd -W)"; EDGE="/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
PERFIL="$(mktemp -d)"
perl livro.pl < livro.txt > livro.html
perl livro.pl en < livro-en.txt > livro-en.html
for n in ${1:-dossie livro livro-en}; do   # um nome só gera só aquele PDF
	"$EDGE" --headless --disable-gpu --user-data-dir="$(cygpath -w "$PERFIL")" --no-pdf-header-footer \
		--print-to-pdf="$(cygpath -w "$AQUI/../gardensecrets-$n.pdf")" "file:///$AQUI/$n.html" 2>/dev/null
done
sleep 2; rm -rf "${PERFIL:?}"; rm -f livro.html livro-en.html
ls -la ../gardensecrets-*.pdf

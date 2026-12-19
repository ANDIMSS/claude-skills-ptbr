#!/usr/bin/env bash
# Copia as skills locais para o repo, procura dados pessoais e faz push.
# Uso: bash sincronizar.sh
set -euo pipefail
cd "$(dirname "$0")"
DEST=plugins/skills-ptbr/skills
SRC="$HOME/.claude/skills"
copiar() { rm -rf "$DEST/$1"; cp -r "$2" "$DEST/$1"; }
copiar revisar-seguranca "$SRC/revisar-seguranca"
copiar auditoria-111 "$SRC/auditoria-111"
copiar llm-council "$SRC/llm-council"
for s in animate animate-expo animation-performance animation-vocabulary apple-design ask-emil ask-sonner break-ui choreograph emil-design-eng find-animation-opportunities gestures improve-animations learn-taste mobile-native pick-ui-library prototype remove-animations review-animations write-swift; do copiar "$s" "$SRC/$s"; done
copiar transparencia-financeira "$SRC/transparencia-financeira"
# Stack de design e motion (14 skills MIT de affaan-m, wshobson e sickn33): vem direto
# dos repositórios de origem, não de ~/.claude/skills, então este script não mexe nela.
CTX=$(find "$SRC/synced" -maxdepth 2 -type d -name arquivos-de-contexto | head -1)
[ -n "$CTX" ] && copiar arquivos-de-contexto "$CTX"
find "$DEST" -depth \( -name __pycache__ -o -name .git \) -exec rm -rf {} +

# Bloqueia o push se achar algo pessoal
PADRAO='uande|uanderson|batista|gmail|hotmail|[A-Za-z]:[/\]Users|(sk|pk|rk)_(live|test)_[A-Za-z0-9]{8}|sk-[A-Za-z0-9]{16}|ghp_[A-Za-z0-9]{20}|AKIA[A-Z0-9]{12}|eyJ[A-Za-z0-9_-]{20}|9[0-9]{4}-?[0-9]{4}|[0-9]{3}\.[0-9]{3}\.[0-9]{3}-[0-9]{2}'
if grep -rniIE "$PADRAO" "$DEST"; then
  echo "PARADO: possivel dado pessoal acima. Nada foi enviado."; exit 1
fi

git add -A
git diff --cached --quiet && { echo "Sem mudancas."; exit 0; }
git commit -qm "Atualiza skills ($(date +%F))"
git push -q && echo "Enviado."

#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

MAIN="monografia"
OUT_DIR="out"

usage() {
  echo "Uso: ./compile.sh [--ata-tcc1 | --ata-tcc2 | --reunioes | --clean | --watch]"
  echo "  (sem argumentos)  Compila monografia.tex -> out/monografia.pdf"
  echo "  --ata-tcc1        Compila 1-pre-textual/ata-tcc1.tex -> out/ata-tcc1.pdf"
  echo "  --ata-tcc2        Compila 1-pre-textual/ata-tcc2.tex -> out/ata-tcc2.pdf"
  echo "  --reunioes        Compila 4-reunioes/caderno-reunioes.tex -> out/reunioes.pdf"
  echo "  --watch           Recompila automaticamente ao salvar arquivos"
  echo "  --clean           Remove a pasta out/ e arquivos auxiliares"
}

case "${1:-}" in
  --ata-tcc1)
    mkdir -p "$OUT_DIR"
    echo "[ufcimg-v2] Compilando Ata de TCC 1..."
    pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$OUT_DIR" "1-pre-textual/ata-tcc1.tex" > /dev/null
    echo "[ufcimg-v2] Concluído com sucesso: $OUT_DIR/ata-tcc1.pdf"
    exit 0
    ;;
  --ata-tcc2)
    mkdir -p "$OUT_DIR"
    echo "[ufcimg-v2] Compilando Ata de Defesa Pública de TCC 2..."
    pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$OUT_DIR" "1-pre-textual/ata-tcc2.tex" > /dev/null
    echo "[ufcimg-v2] Concluído com sucesso: $OUT_DIR/ata-tcc2.pdf"
    exit 0
    ;;
  --reunioes)
    mkdir -p "$OUT_DIR"
    echo "[ufcimg-v2] Compilando Caderno de Reuniões..."
    pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$OUT_DIR" -jobname=reunioes "4-reunioes/caderno-reunioes.tex" > /dev/null
    pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$OUT_DIR" -jobname=reunioes "4-reunioes/caderno-reunioes.tex" > /dev/null
    echo "[ufcimg-v2] Concluído com sucesso: $OUT_DIR/reunioes.pdf"
    exit 0
    ;;
  --clean)
    rm -rf "$OUT_DIR" *.aux *.bbl *.blg *.brf *.fdb_latexmk *.fls *.idx *.ilg *.ind *.lof *.lol *.log *.lot *.out *.toc *.synctex.gz
    echo "[ufcimg-v2] Limpeza concluída."
    exit 0
    ;;
  --watch)
    mkdir -p "$OUT_DIR"
    exec latexmk -pdf -pvc -interaction=nonstopmode -output-directory="$OUT_DIR" "${MAIN}.tex"
    ;;
  "")
    ;;
  *)
    usage
    exit 1
    ;;
esac

mkdir -p "$OUT_DIR"

echo "[ufcimg-v2] 1/4 Primeira passagem (pdflatex)..."
pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$OUT_DIR" "${MAIN}.tex" > /dev/null

echo "[ufcimg-v2] 2/4 Processando bibliografia (bibtex)..."
BIBINPUTS="$ROOT:" BSTINPUTS="$ROOT:" bibtex "$OUT_DIR/${MAIN}" || true

echo "[ufcimg-v2] 3/4 Segunda passagem (pdflatex)..."
pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$OUT_DIR" "${MAIN}.tex" > /dev/null

echo "[ufcimg-v2] 4/4 Passagem final para estabilizar referências..."
pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$OUT_DIR" "${MAIN}.tex" > /dev/null

LOG_FILE="$OUT_DIR/${MAIN}.log"
if grep -Eq 'There were undefined (references|citations)' "$LOG_FILE"; then
  echo "[ufcimg-v2] AVISO: Existem referências ou citações indefinidas. Verifique $LOG_FILE."
fi

if command -v texcount >/dev/null 2>&1; then
  texcount -1 -sum -inc "${MAIN}.tex" > "$OUT_DIR/wordcount.txt" 2>/dev/null || true
fi

echo "[ufcimg-v2] Concluído com sucesso: $OUT_DIR/${MAIN}.pdf"

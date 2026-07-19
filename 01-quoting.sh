#!/usr/bin/env bash
set -euo pipefail

PLIK="raport z danymi.txt"
touch "$PLIK"

echo "--- bez cudzysłowów ---"
ls -l $PLIK || echo "(padło)"

echo "--- w cudzysłowach ---"
ls -l "$PLIK"

rm "$PLIK"

#!/usr/bin/env bash

# Pokazuje word splitting: $ZMIENNA bez cudzysłowów zostaje rozbita po spacjach, więc jedna nazwa pliku staje się kilkoma argumentami. 
# "$ZMIENNA" przekazuje ją w całości.

set -euo pipefail

PLIK="raport z danymi.txt"
touch "$PLIK"

echo "--- bez cudzysłowów ---"
ls -l $PLIK || echo "(padło)"

echo "--- w cudzysłowach ---"
ls -l "$PLIK"

rm "$PLIK"

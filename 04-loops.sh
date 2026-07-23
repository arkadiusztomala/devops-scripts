#!/usr/bin/env bash
set -euo pipefail

# Zestaw demonstracji pętli: for po zakresie, for po globie, while z licznikiem, for z warunkiem sprawdzającym bit wykonywalności plików.

for f in *.sh; do
	echo "Znaleziono plik skryptowy: $f"
done

LICZNIK=3
while [[ $LICZNIK -ge 1 ]]; do
	echo "Odliczanie: $LICZNIK"
	LICZNIK=$((LICZNIK - 1))
done
echo "START!"

for PLIK in *.sh; do
	if [[ -x "$PLIK" ]]; then
		echo "[OK] $PLIK"
	else
		echo "[BRAK] $PLIK"
	fi
done

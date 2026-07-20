#!/usr/bin/env bash
set -euo pipefail

for i in {1..5}; do
	echo "Liczba: $i"
done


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
	else [[ ! -x "$PLIK" ]]
		echo "[BRAK] $PLIK"
	fi
done

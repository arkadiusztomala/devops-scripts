#!/usr/bin/env bash
set -euo pipefail

# Sprawdza podaną ścieżkę i raportuje, czy to katalog (z liczbą elementów) czy plik (z rozmiarem). 
# Wzorzec guard clauses z rozróżnialnymi kodami wyjścia.

if [[ $# -lt 1 ]]; then
        echo "Użycie: $0 <ścieżka>" >&2
        exit 1
fi


if [[ ! -e "$1" ]]; then
	echo "Ścieżka nie istnieje: $1" >&2
	exit 2
fi

if [[ -d "$1" ]]; then
	ILE=$(find "$1" -maxdepth 1 -mindepth 1 -printf '.'  | wc -c)
	echo "Katalog: $1 (elementów: $ILE)"
	exit 0
elif [[ -f "$1" ]]; then
	ROZMIAR=$(stat -c%s "$1")
	echo "Plik: $1 (rozmiar: $ROZMIAR bajtów)"
	exit 0
else
	echo "Ścieżka istnieje, ale to nie jest zwykły plik ani katalog: $1" >&2
	exit 3
fi

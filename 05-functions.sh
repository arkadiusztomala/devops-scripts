#!/usr/bin/env bash
set -euo pipefail

# Dwa kontrakty funkcji obok siebie: return zwraca kod do użycia w if, echo zwraca dane do przechwycenia przez $(...).

czy_istnieje() {
	if [[ -e "$1" ]]; then
		return 0
	else
		return 1
	fi
}

if czy_istnieje "/etc/passwd"; then
	echo "istnieje"
else
	echo "nie istnieje"
fi

if czy_istnieje "/nie-ma-takiego-pliku"; then
	echo "istnieje"
else
	echo "nie istnieje"
fi
	

policz_skrypty() {
	find "$1" -maxdepth 1 -name '*.sh' -printf '.' | wc -c
}

ILE=$(policz_skrypty /home/arek/projects/devops/devops-scripts/)

echo "Skryptów w katalogu: $ILE"

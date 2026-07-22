#!/usr/bin/env bash
set -euo pipefail

# Archiwizuje logi starsze niż 7 dni do podkatalogu archiwum/.
# Użycie: ./06-cleanup.sh <katalog>
# Kody: 0 OK, 1 brak argumentu, 2 ścieżka nie istnieje, 3 nie jest katalogiem

if [[ $# -lt 1 ]]; then
        echo "Nie podano ścieżki" >&2
        exit 1
fi 

KATALOG="$1"

if [[ ! -e "$KATALOG" ]]; then
    echo "Ścieżka nie istnieje: $KATALOG" >&2
    exit 2
fi

if [[ ! -d "$KATALOG" ]]; then
    echo "Nie jest katalogiem: $KATALOG" >&2
    exit 3
fi

mkdir -p "$KATALOG/archiwum"

LICZNIK=0

while IFS= read -r -d '' PLIK; do
    mv "$PLIK" "$KATALOG/archiwum"
    LICZNIK=$((LICZNIK + 1))
done < <(find "$KATALOG" -maxdepth 1 -name '*.log' -mtime +7 -print0)
echo "Przeniesiono plików: $LICZNIK"

ILE=$(find "$KATALOG" -maxdepth 1 -name '*.log' | wc -l)

echo "Pozostało logów w katalogu: $ILE"
exit 0

# devops-scripts

Skrypty w Bashu pisane w ramach ścieżki nauki DevOps/Cloud. Każdy rozwiązuje
konkretny problem albo demonstruje mechanizm, na który trafiłem w praktyce —
wszystkie napisane i zweryfikowane w terminalu, nie przepisane z tutoriali.

Nacisk położony na to, co odróżnia skrypt do CI od skryptu do klikania:
walidacja wejścia, rozróżnialne kody wyjścia, komunikaty błędów na stderr.

## Skrypty

| skrypt | co robi |
|---|---|
| `01-quoting.sh` | Pokazuje word splitting: `$ZMIENNA` bez cudzysłowów zostaje rozbita po spacjach, więc jedna nazwa pliku staje się kilkoma argumentami. `"$ZMIENNA"` przekazuje ją w całości. |
| `02-check-path.sh` | Sprawdza podaną ścieżkę i raportuje, czy to katalog (z liczbą elementów) czy plik (z rozmiarem). Wzorzec guard clauses z rozróżnialnymi kodami wyjścia. |
| `03-audit.sh` | Mini-audyt systemu: dane hosta, obecność `sshd_config`, liczba kont z UID ≥ 1000. Akumuluje błędy i zwraca kod zależny od stanu maszyny — nadaje się jako bramka w pipelinie. |
| `04-loops.sh` | Zestaw demonstracji pętli: `for` po zakresie, `for` po globie, `while` z licznikiem, `for` z warunkiem sprawdzającym bit wykonywalności plików. |
| `05-functions.sh` | Dwa kontrakty funkcji obok siebie: `return` zwraca kod do użycia w `if`, `echo` zwraca dane do przechwycenia przez `$(...)`. |
| `06-cleanup.sh` | Archiwizuje logi starsze niż 7 dni do podkatalogu `archiwum/`. Przenosi, nie kasuje. Iteracja odporna na nazwy plików ze spacjami. |

## Użycie

### `02-check-path.sh <ścieżka>`

```bash
./02-check-path.sh /etc            # Katalog: /etc (elementów: 172)
./02-check-path.sh /etc/hostname   # Plik: /etc/hostname (rozmiar: 16 bajtów)
```

| kod | znaczenie |
|---|---|
| 0 | ścieżka sprawdzona poprawnie |
| 1 | nie podano argumentu |
| 2 | ścieżka nie istnieje |
| 3 | istnieje, ale nie jest zwykłym plikiem ani katalogiem |

### `03-audit.sh`

```bash
./03-audit.sh
```

| kod | znaczenie |
|---|---|
| 0 | wszystkie kontrole przeszły |
| 1 | przynajmniej jedna kontrola zawiodła |

Kod wyjścia śledzi rzeczywisty stan systemu, więc skrypt może służyć jako
warunek w pipelinie: zielono tylko wtedy, gdy maszyna spełnia założenia.

### `06-cleanup.sh <katalog>`

```bash
./06-cleanup.sh ~/logi
# Przeniesiono plików: 3
# Pozostało logów w katalogu: 2
```

| kod | znaczenie |
|---|---|
| 0 | zakończono poprawnie |
| 1 | nie podano argumentu |
| 2 | ścieżka nie istnieje |
| 3 | ścieżka nie jest katalogiem |

Skrypt jest idempotentny — ponowne uruchomienie na tym samym katalogu nie
zmienia stanu i nie zwraca błędu.

## Konwencje

Stosowane w każdym skrypcie w tym repo:

- `#!/usr/bin/env bash` — interpreter wyszukiwany przez `env`, niezależnie od dystrybucji
- `set -euo pipefail` — przerwanie przy pierwszym błędzie (`-e`), błąd przy
  niezdefiniowanej zmiennej (`-u`), błąd gdy padnie dowolne ogniwo potoku (`-o pipefail`)
- walidacja wejścia jako guard clauses — wyjście przy błędzie, cisza przy sukcesie
- komunikaty błędów na `stderr` (`>&2`), dane na `stdout`
- kody wyjścia rozróżniają przyczynę błędu, nie tylko sam fakt
- zmienne zawsze w cudzysłowach (`"$1"`), iteracja po plikach przez `find -print0`
- każdy skrypt przechodzi `shellcheck` bez ostrzeżeń
- gałąź `main` chroniona rulesetem — każda zmiana wchodzi przez Pull Request

## Wymagania

- Bash 4+
- coreutils, findutils
- opcjonalnie `shellcheck` (`sudo apt install shellcheck`) do weryfikacji
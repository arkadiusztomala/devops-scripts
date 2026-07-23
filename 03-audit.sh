#!/usr/bin/env bash
set -euo pipefail

# Mini-audyt systemu: dane hosta, obecność sshd_config, liczba kont z UID ≥ 1000. 
# Akumuluje błędy i zwraca kod zależny od stanu maszyny — nadaje się jako bramka w pipelinie.

BLEDY=0

# --- informacje ---
echo "Host:    $(hostname)"
echo "System:  $(. /etc/os-release && echo "$PRETTY_NAME")"
echo "Uptime:  $(uptime -p)"
echo

# --- kontrole ---
if [[ -f /etc/ssh/sshd_config ]]; then
    echo "[OK]   sshd_config istnieje"
else
    echo "[FAIL] brak /etc/ssh/sshd_config" >&2
    BLEDY=$((BLEDY + 1))
fi

# --- kontrola kont użytkowników ---
KONTA=$(awk -F: '$3>=1000 && $1!="nobody" {print $1}' /etc/passwd)
LICZBA=$(echo "$KONTA" | grep -c . || true)

# oczekiwany stan: jedno konto operatora; wiecej = konto do wyjaśnienia
if [[ $LICZBA -gt 1 ]]; then  
    echo "[FAIL] więcej kont użytkowników niż oczekiwano ($LICZBA)" >&2
    BLEDY=$((BLEDY + 1))
else
    echo "[OK]   liczba kont użytkowników: $LICZBA"
fi

# shellcheck disable=SC2001
echo "$KONTA" | sed 's/^/       - /' 

echo
if [[ $BLEDY -gt 0 ]]; then
    echo "Audyt zakończony: $BLEDY nieudanych kontroli" >&2
    exit 1
fi
echo "Audyt zakończony: wszystkie kontrole OK"
exit 0

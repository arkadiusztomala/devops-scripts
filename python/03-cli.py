import argparse
import json
import sys

parser = argparse.ArgumentParser(description="Raport maszyn z pliku JSON")
parser.add_argument("plik", help="ścieżka do pliku JSON z serverami")
args = parser.parse_args()

try:
    with open(args.plik) as plik:
        server_list = json.load(plik)
except FileNotFoundError:
    print(f"Błąd: plik nie istnieje: {args.plik}", file=sys.stderr)
    sys.exit(2)
except json.JSONDecodeError:
    print(f"Błąd: plik nie jest poprawnym JSON-em: {args.plik}", file=sys.stderr)
    sys.exit(3)

counter = 0

for server in server_list:
    print(f"Serwer: {server['nazwa']} ({server['region']}) - {server['cpu']} CPU - {server['status']}")

    if server["status"] == "running":
        counter += 1

print(f"Uruchomionych: {counter} z {len(server_list)}")
sys.exit(0)

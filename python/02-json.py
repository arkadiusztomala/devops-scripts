import json

licznik = 0

with open("maszyny.json") as plik:
    maszyny = json.load(plik)

for maszyna in maszyny:
    print(f"Serwer: {maszyna['nazwa']} ({maszyna['region']}) - {maszyna['cpu']} CPU - {maszyna['status']}")

    if maszyna["status"] == "running":
        licznik += 1

print(f"Uruchomionych: {licznik} z {len(maszyny)}")

# 1. Lista trzech nazw serwerów. Wypisz każdą w pętli, w formacie Serwer: web-01. Na końcu, po pętli, wypisz ile ich jest.

serwery = ["web-01", "web-02", "web-03"]

for s in serwery:
    print(f"Serwer: {s}")
print(f"Serwerów: {len(serwery)}")

# 2. Słownik opisujący jedną maszynę: nazwa, region, liczba CPU, status (running/stopped). Wypisz wszystkie pary klucz-wartość w pętli.

maszyna1 = {"nazwa": "web-01", "region": "eu-central-1", "cpu": 2, "status": "running"}

for klucz, wartosc in maszyna1.items():
    print(f"{klucz}: {wartosc}")

# 3. Lista słowników — trzy maszyny, każda o tej samej strukturze co w zadaniu 2. Przejdź po niej i dla każdej wypisz jedną linię: web-01 (eu-central-1) — 2 CPU — running.

    # 4. Do zadania 3 dołóż warunek: policz maszyny ze statusem running i wypisz na końcu Uruchomionych: X z Y.

maszyna2 = {"nazwa": "web-02", "region": "eu-central-1", "cpu": 4, "status": "stopped"}

maszyna3 = {"nazwa": "web-03", "region": "eu-central-2", "cpu": 2, "status": "running"}

lista_maszyn = [maszyna1, maszyna2, maszyna3]
licznik = 0

for maszyna in lista_maszyn:
    print(f"Serwer: {maszyna['nazwa']} ({maszyna['region']}) - {maszyna['cpu']} CPU - {maszyna['status']}")

    if maszyna["status"] == "running":
        licznik += 1
        
print(f"Uruchomionych: {licznik} z {len(lista_maszyn)}")


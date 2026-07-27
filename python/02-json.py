import json

running = 0

with open("vms.json") as file:
    vms = json.load(file)

for vm in vms:
    size = vm.get("hardwareProfile", {}).get("vmSize", "empty")
    print(f"Server: {vm['name']} ({vm['location']}) - {size} - {vm['powerState']}")
    if vm["powerState"] == "VM running":
        running += 1

print(f"Running: {running} of {len(vms)}")

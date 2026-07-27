# 1. List of server names. Print each one in a loop as "Server: web-01".
#    After the loop, print how many there are.
servers = ["web-01", "web-02", "web-03"]
for server in servers:
    print(f"Server: {server}")
print(f"Servers: {len(servers)}")

# 2. Dictionary describing one machine: name, region, CPU count, status
#    (running/stopped). Print each key-value pair in a loop.
vm1 = {"name": "web-01", "region": "eu-central-1", "cpu": 2, "status": "running"}
for key, value in vm1.items():
    print(f"{key}: {value}")

# 3. List of dictionaries — three machines with the same structure as above.
#    For each, print one line: web-01 (eu-central-1) - 2 CPU - running
# 4. Count the machines with status "running" and print "Running: X of Y".
vm2 = {"name": "web-02", "region": "eu-central-1", "cpu": 4, "status": "stopped"}
vm3 = {"name": "web-03", "region": "eu-central-2", "cpu": 2, "status": "running"}
vms = [vm1, vm2, vm3]

running = 0
for vm in vms:
    print(f"Server: {vm['name']} ({vm['region']}) - {vm['cpu']} CPU - {vm['status']}")
    if vm["status"] == "running":
        running += 1
print(f"Running: {running} of {len(vms)}")

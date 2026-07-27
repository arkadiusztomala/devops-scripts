import argparse
import json
import sys

parser = argparse.ArgumentParser(description="Reads a JSON file containing VM information and prints the status of each VM.")
parser.add_argument("file", help="Path to the JSON file containing VM information")
args = parser.parse_args()

try:
    with open(args.file) as file:
        vms = json.load(file)
except FileNotFoundError:
    print(f"Error: file not found: {args.file}", file=sys.stderr)
    sys.exit(4)
except json.JSONDecodeError:
    print(f"Error: not valid JSON: {args.file}", file=sys.stderr)
    sys.exit(3)

counter = 0

for vm in vms:
    print(f"Server: {vm.get('name')} ({vm.get('location')}) - {vm.get('hardwareProfile', {}).get('vmSize', 'empty')} - {vm.get('powerState')}")

    if vm.get('powerState') == "VM running":
        counter += 1

print(f"Running: {counter} out of {len(vms)}")
sys.exit(0)

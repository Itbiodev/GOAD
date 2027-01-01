#!/usr/bin/env bash
# Deallocate every VM of the GOAD lab (stops compute billing; disks + public IP still bill, ~$35/mo).
source "$(dirname "$0")/_common.sh"
ids=$(az vm list -g "$RG" --query "[].id" -o tsv)
echo "[*] Deallocating: $(az vm list -g "$RG" --query "[].name" -o tsv | tr '\n' ' ')"
az vm deallocate --ids $ids -o none
echo "[+] Lab deallocated, compute billing stopped."

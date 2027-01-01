#!/usr/bin/env bash
# Start every VM of the GOAD lab (parallel) and print the jumpbox connection info.
source "$(dirname "$0")/_common.sh"
ids=$(az vm list -g "$RG" --query "[].id" -o tsv)
echo "[*] Starting: $(az vm list -g "$RG" --query "[].name" -o tsv | tr '\n' ' ')"
az vm start --ids $ids -o none
echo "[+] All VMs running"
# refresh the jumpbox SSH allow-rule to your current public IP (home IPs change)
myip=$(curl -s https://api.ipify.org)
nsg=$(az network nsg list -g "$RG" --query "[0].name" -o tsv)
az network nsg rule update -g "$RG" --nsg-name "$nsg" -n AllowSSHInboundOnly --source-address-prefixes "$myip/32" -o none
echo "[+] SSH allowed from $myip/32"
ip=$(az network public-ip list -g "$RG" --query "[0].ipAddress" -o tsv)
key=$(ls -d "$(dirname "$0")"/../workspace/*/ssh_keys/ubuntu-jumpbox.pem 2>/dev/null | head -1 || true)
echo "[+] Jumpbox: ssh -i ${key:-<workspace>/ssh_keys/ubuntu-jumpbox.pem} goad@$ip"
echo "    SOCKS proxy: ssh -i ${key:-...} -D 1080 -N goad@$ip"
echo "[i] Give the DCs ~3-5 min to finish booting before attacking."

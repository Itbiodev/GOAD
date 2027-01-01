#!/usr/bin/env bash
# Shared helper: resolve the GOAD resource group (GOAD-<instance_id>).
# Override with: GOAD_RG=GOAD-xxxx ./lab-on.sh   or   ./lab-on.sh GOAD-xxxx
set -euo pipefail
# uses the current az subscription; override with AZ_SUBSCRIPTION=<id>
[ -n "${AZ_SUBSCRIPTION:-}" ] && az account set --subscription "$AZ_SUBSCRIPTION"
RG="${1:-${GOAD_RG:-}}"
if [ -z "$RG" ]; then
  mapfile -t rgs < <(az group list --query "[?starts_with(name,'GOAD-')].name" -o tsv)
  if [ "${#rgs[@]}" -eq 0 ]; then echo "[-] No GOAD-* resource group found"; exit 1; fi
  if [ "${#rgs[@]}" -gt 1 ]; then echo "[-] Several GOAD RGs found, pass one as argument:"; printf '    %s\n' "${rgs[@]}"; exit 1; fi
  RG="${rgs[0]}"
fi
echo "[*] Resource group: $RG"

#!/usr/bin/env bash
# Show power state of every VM in the GOAD lab.
source "$(dirname "$0")/_common.sh"
az vm list -g "$RG" -d --query "[].{VM:name, State:powerState, Size:hardwareProfile.vmSize, PrivateIP:privateIps, PublicIP:publicIps}" -o table

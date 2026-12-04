#!/usr/bin/env bash
set -euo pipefail
RG="rg-governance-demo"
az lock delete --name no-delete --resource-group "$RG"
az group delete --name "$RG" --yes --no-wait
echo ">> Cleanup started."

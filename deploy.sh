#!/usr/bin/env bash
# One-command setup:  ./deploy.sh
set -euo pipefail

LOCATION="centralindia"

echo ">> Checking login..."
az account show >/dev/null 2>&1 || az login

# Assign the role to the signed-in user (change if you want someone else)
PRINCIPAL_ID=$(az ad signed-in-user show --query id -o tsv 2>/dev/null || echo "")

echo ">> Deploying Governance Starter Kit..."
az deployment sub create \
  --name governance-kit \
  --location "$LOCATION" \
  --template-file main.bicep \
  --parameters params.json \
  --parameters principalId="$PRINCIPAL_ID"

echo ">> Done. Verify in the portal:"
echo "   Policy > Compliance | Resource group > Locks | Access control (IAM) | Cost Management > Budgets"

#!/usr/bin/env bash
# Quick demo of the guardrails
RG="rg-governance-demo"

echo "1) Create storage in a blocked region (should FAIL - policy):"
az storage account create -n "gov$RANDOM$RANDOM" -g "$RG" -l eastus --sku Standard_LRS --tags owner=me

echo "2) Create storage with no owner tag (should FAIL - policy):"
az storage account create -n "gov$RANDOM$RANDOM" -g "$RG" -l centralindia --sku Standard_LRS

echo "3) Delete the resource group (should FAIL - lock):"
az group delete -n "$RG" --yes

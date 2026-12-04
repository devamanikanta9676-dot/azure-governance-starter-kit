# Azure Governance Starter Kit

A Bicep package that applies governance guardrails (policies, a resource lock, RBAC and a budget) to a new Azure resource group with **one command**.

**Project:** CS063 – Governance Starter Kit (Module Capstone)

## What it does

| Feature | What is applied | Bicep file |
|---|---|---|
| Resource group | Creates `rg-governance-demo` in Central India | `main.bicep` |
| Azure Policy | Allowed locations, require `owner` tag, allowed VM SKUs | `modules/policy.bicep` |
| Resource lock | `CanNotDelete` lock named `no-delete` | `modules/lock.bicep` |
| RBAC | Assigns the Reader role to the signed-in user | `modules/rbac.bicep` |
| Budget | Monthly budget with email alerts at 50%, 80% and 100% | `modules/budget.bicep` |

## Project structure

```
azure-governance-starter-kit/
├── main.bicep          # Subscription-scope template, calls all modules
├── params.json         # Parameters (edit your email here)
├── deploy.sh           # One-command setup
├── test.sh             # Demo: shows the guardrails blocking actions
├── cleanup.sh          # Removes the lock and deletes the resource group
└── modules/
    ├── policy.bicep
    ├── lock.bicep
    ├── rbac.bicep
    └── budget.bicep
```

## Prerequisites

- An Azure subscription (Azure for Students works)
- Owner role on the subscription
- Azure CLI with Bicep (both are pre-installed in **Azure Cloud Shell**, Bash)

## How to run

1. Open `params.json` and set `contactEmail` to your email.
2. Open Azure Cloud Shell (Bash) and upload the files, or clone this repo:
   ```bash
   git clone https://github.com/<your-username>/azure-governance-starter-kit.git
   cd azure-governance-starter-kit
   ```
3. Deploy with one command:
   ```bash
   chmod +x *.sh
   ./deploy.sh
   ```
4. Wait 1 to 3 minutes until you see `>> Done.`

## Parameters

| Parameter | Default | Description |
|---|---|---|
| `rgName` | `rg-governance-demo` | Resource group name |
| `location` | `centralindia` | Region of the resource group |
| `allowedLocations` | `centralindia`, `southindia` | Regions where resources are allowed |
| `allowedVmSkus` | `Standard_B1s`, `Standard_B2s`, `Standard_D2s_v3` | Allowed VM sizes |
| `requiredTagName` | `owner` | Tag every resource must have |
| `roleName` | `Reader` | Role given to the user (`Reader` or `Contributor`) |
| `budgetAmount` | `1000` | Monthly budget amount |
| `contactEmail` | (required) | Email for budget alerts |

## Verify the deployment

In the Azure Portal, open **Resource groups → rg-governance-demo**:

- **Policies** – three policy assignments
- **Locks** – `no-delete`
- **Access control (IAM) → Role assignments** – Reader
- **Cost Management → Budgets** – `monthly-budget`

## Test the guardrails

```bash
./test.sh
```

All three attempts should **fail**, which proves the rules work:

1. A resource in a blocked region is rejected by the **allowed locations** policy.
2. A resource without the `owner` tag is rejected by the **require tag** policy.
3. Deleting the resource group is blocked by the **lock** (`ScopeLocked`).

> Note: On Azure for Students, some regions are blocked by the subscription itself (`RequestDisallowedByAzure`). Use a region such as `eastasia` to see this kit's own policy block it (`RequestDisallowedByPolicy`).

## Cleanup

```bash
./cleanup.sh
```

This removes the lock first, then deletes the resource group and everything in it.

## Tools used

Azure Bicep, Azure CLI, Azure Policy, Azure RBAC, Azure Resource Locks, Azure Cost Management.


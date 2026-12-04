targetScope = 'subscription'

@description('Name of the new resource group')
param rgName string = 'rg-governance-demo'

@description('Azure region for the resource group')
param location string = 'centralindia'

@description('Regions resources are allowed in')
param allowedLocations array = [
  'centralindia'
  'southindia'
]

@description('VM sizes allowed in the resource group')
param allowedVmSkus array = [
  'Standard_B1s'
  'Standard_B2s'
  'Standard_D2s_v3'
]

@description('Tag every resource must have')
param requiredTagName string = 'owner'

@description('Object ID of the user/group to receive the role (leave empty to skip)')
param principalId string = ''

@allowed([
  'Reader'
  'Contributor'
])
param roleName string = 'Reader'

@description('Monthly budget amount (in your billing currency)')
param budgetAmount int = 1000

@description('Email that receives budget alerts')
param contactEmail string

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: rgName
  location: location
  tags: {
    owner: 'governance-kit'
    purpose: 'demo'
  }
}

module policy 'modules/policy.bicep' = {
  name: 'policy-deploy'
  scope: rg
  params: {
    allowedLocations: allowedLocations
    allowedVmSkus: allowedVmSkus
    requiredTagName: requiredTagName
  }
}

module rbac 'modules/rbac.bicep' = if (!empty(principalId)) {
  name: 'rbac-deploy'
  scope: rg
  params: {
    principalId: principalId
    roleName: roleName
  }
}

module budget 'modules/budget.bicep' = {
  name: 'budget-deploy'
  scope: rg
  params: {
    amount: budgetAmount
    contactEmail: contactEmail
  }
}

// Lock last, so it does not block the other deployments
module lock 'modules/lock.bicep' = {
  name: 'lock-deploy'
  scope: rg
  dependsOn: [
    policy
    rbac
    budget
  ]
}

output resourceGroupId string = rg.id

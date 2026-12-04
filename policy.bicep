targetScope = 'resourceGroup'

param allowedLocations array
param allowedVmSkus array
param requiredTagName string

// Built-in policy definition IDs
var allowedLocationsDefId = '/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c'
var requireTagDefId       = '/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99'
var allowedVmSkuDefId     = '/providers/Microsoft.Authorization/policyDefinitions/cccc23c7-8427-4f53-ad12-b6a63eb452b3'

resource polLocations 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'allowed-locations'
  properties: {
    displayName: 'Allowed locations'
    policyDefinitionId: allowedLocationsDefId
    parameters: {
      listOfAllowedLocations: { value: allowedLocations }
    }
  }
}

resource polTag 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'require-owner-tag'
  properties: {
    displayName: 'Require tag: ${requiredTagName}'
    policyDefinitionId: requireTagDefId
    parameters: {
      tagName: { value: requiredTagName }
    }
  }
}

resource polSku 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'allowed-vm-skus'
  properties: {
    displayName: 'Allowed VM SKUs'
    policyDefinitionId: allowedVmSkuDefId
    parameters: {
      listOfAllowedSKUs: { value: allowedVmSkus }
    }
  }
}

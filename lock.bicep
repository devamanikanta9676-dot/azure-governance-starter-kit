targetScope = 'resourceGroup'

resource lock 'Microsoft.Authorization/locks@2020-05-01' = {
  name: 'no-delete'
  properties: {
    level: 'CanNotDelete'
    notes: 'Protects the resource group from accidental deletion'
  }
}

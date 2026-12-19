
# SecretRotationPolicy


## Properties

Name | Type
------------ | -------------
`organizationId` | string
`projectId` | string
`environmentId` | string
`secretId` | string
`intervalSeconds` | number
`nextRotationAt` | string
`enabled` | boolean
`updatedAt` | string

## Example

```typescript
import type { SecretRotationPolicy } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "organizationId": null,
  "projectId": null,
  "environmentId": null,
  "secretId": null,
  "intervalSeconds": null,
  "nextRotationAt": null,
  "enabled": null,
  "updatedAt": null,
} satisfies SecretRotationPolicy

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as SecretRotationPolicy
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



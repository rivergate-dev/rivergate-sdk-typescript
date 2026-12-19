
# SecretRetentionPolicy


## Properties

Name | Type
------------ | -------------
`organizationId` | string
`projectId` | string
`retentionDays` | number
`usesDefault` | boolean
`updatedAt` | string

## Example

```typescript
import type { SecretRetentionPolicy } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "organizationId": null,
  "projectId": null,
  "retentionDays": null,
  "usesDefault": null,
  "updatedAt": null,
} satisfies SecretRetentionPolicy

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as SecretRetentionPolicy
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



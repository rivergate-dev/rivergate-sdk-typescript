
# DynamicCredentialLease


## Properties

Name | Type
------------ | -------------
`id` | string
`organizationId` | string
`projectId` | string
`providerId` | string
`principalId` | string
`status` | string
`expiresAt` | string
`createdAt` | string
`updatedAt` | string
`revokedAt` | string

## Example

```typescript
import type { DynamicCredentialLease } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "organizationId": null,
  "projectId": null,
  "providerId": null,
  "principalId": null,
  "status": null,
  "expiresAt": null,
  "createdAt": null,
  "updatedAt": null,
  "revokedAt": null,
} satisfies DynamicCredentialLease

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as DynamicCredentialLease
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



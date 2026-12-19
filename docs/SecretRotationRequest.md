
# SecretRotationRequest


## Properties

Name | Type
------------ | -------------
`id` | string
`secretId` | string
`dueAt` | string
`status` | string
`completedVersionNumber` | number
`createdAt` | string
`completedAt` | string

## Example

```typescript
import type { SecretRotationRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "secretId": null,
  "dueAt": null,
  "status": null,
  "completedVersionNumber": null,
  "createdAt": null,
  "completedAt": null,
} satisfies SecretRotationRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as SecretRotationRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



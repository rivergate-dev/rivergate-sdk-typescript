
# KMSDestructionRequest


## Properties

Name | Type
------------ | -------------
`id` | string
`keyId` | string
`requestedBy` | string
`requestedAt` | string
`destroyAfter` | string
`status` | string

## Example

```typescript
import type { KMSDestructionRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "keyId": null,
  "requestedBy": null,
  "requestedAt": null,
  "destroyAfter": null,
  "status": null,
} satisfies KMSDestructionRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as KMSDestructionRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



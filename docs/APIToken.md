
# APIToken


## Properties

Name | Type
------------ | -------------
`id` | string
`name` | string
`createdAt` | string
`expiresAt` | string
`revokedAt` | string

## Example

```typescript
import type { APIToken } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "name": null,
  "createdAt": null,
  "expiresAt": null,
  "revokedAt": null,
} satisfies APIToken

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as APIToken
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



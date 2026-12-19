
# CreateSecretRequest


## Properties

Name | Type
------------ | -------------
`name` | string
`type` | string
`value` | string
`description` | string
`tags` | Array&lt;string&gt;
`expiresAt` | string

## Example

```typescript
import type { CreateSecretRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "type": null,
  "value": null,
  "description": null,
  "tags": null,
  "expiresAt": null,
} satisfies CreateSecretRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as CreateSecretRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



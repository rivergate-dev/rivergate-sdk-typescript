
# KMSEnvelope


## Properties

Name | Type
------------ | -------------
`formatVersion` | number
`algorithm` | string
`keyId` | string
`keyVersion` | number
`nonce` | string
`ciphertext` | string
`context` | string

## Example

```typescript
import type { KMSEnvelope } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "formatVersion": null,
  "algorithm": null,
  "keyId": null,
  "keyVersion": null,
  "nonce": null,
  "ciphertext": null,
  "context": null,
} satisfies KMSEnvelope

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as KMSEnvelope
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



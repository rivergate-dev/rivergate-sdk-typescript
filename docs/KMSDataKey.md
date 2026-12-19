
# KMSDataKey


## Properties

Name | Type
------------ | -------------
`keyId` | string
`keyVersion` | number
`plaintextKey` | string
`encryptedKey` | string
`dataKeyId` | string

## Example

```typescript
import type { KMSDataKey } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "keyId": null,
  "keyVersion": null,
  "plaintextKey": null,
  "encryptedKey": null,
  "dataKeyId": null,
} satisfies KMSDataKey

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as KMSDataKey
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)




# UnwrapKMSDataKeyRequest


## Properties

Name | Type
------------ | -------------
`keyVersion` | number
`dataKeyId` | string
`encryptedKey` | string

## Example

```typescript
import type { UnwrapKMSDataKeyRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "keyVersion": null,
  "dataKeyId": null,
  "encryptedKey": null,
} satisfies UnwrapKMSDataKeyRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as UnwrapKMSDataKeyRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



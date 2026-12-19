
# RegisterDynamicCredentialProviderRequestOneOf1


## Properties

Name | Type
------------ | -------------
`providerType` | string
`address` | string
`username` | string
`password` | string
`database` | number
`tls` | boolean
`keyPrefix` | string
`commands` | Set&lt;string&gt;

## Example

```typescript
import type { RegisterDynamicCredentialProviderRequestOneOf1 } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "providerType": null,
  "address": null,
  "username": null,
  "password": null,
  "database": null,
  "tls": null,
  "keyPrefix": null,
  "commands": null,
} satisfies RegisterDynamicCredentialProviderRequestOneOf1

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as RegisterDynamicCredentialProviderRequestOneOf1
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



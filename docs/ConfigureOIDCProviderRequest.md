
# ConfigureOIDCProviderRequest


## Properties

Name | Type
------------ | -------------
`issuer` | string
`clientId` | string
`clientSecret` | string
`redirectUrl` | string

## Example

```typescript
import type { ConfigureOIDCProviderRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "issuer": null,
  "clientId": null,
  "clientSecret": null,
  "redirectUrl": null,
} satisfies ConfigureOIDCProviderRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ConfigureOIDCProviderRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



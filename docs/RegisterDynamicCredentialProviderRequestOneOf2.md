
# RegisterDynamicCredentialProviderRequestOneOf2


## Properties

Name | Type
------------ | -------------
`providerType` | string
`uri` | string
`mongoDatabase` | string
`mongoRoles` | Set&lt;string&gt;

## Example

```typescript
import type { RegisterDynamicCredentialProviderRequestOneOf2 } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "providerType": null,
  "uri": null,
  "mongoDatabase": null,
  "mongoRoles": null,
} satisfies RegisterDynamicCredentialProviderRequestOneOf2

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as RegisterDynamicCredentialProviderRequestOneOf2
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



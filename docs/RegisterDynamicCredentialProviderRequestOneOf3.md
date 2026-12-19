
# RegisterDynamicCredentialProviderRequestOneOf3


## Properties

Name | Type
------------ | -------------
`providerType` | string
`mysqlDsn` | string
`mysqlPrivileges` | Set&lt;string&gt;

## Example

```typescript
import type { RegisterDynamicCredentialProviderRequestOneOf3 } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "providerType": null,
  "mysqlDsn": null,
  "mysqlPrivileges": null,
} satisfies RegisterDynamicCredentialProviderRequestOneOf3

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as RegisterDynamicCredentialProviderRequestOneOf3
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



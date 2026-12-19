
# ConfigureInitialAccessPolicyRequest


## Properties

Name | Type
------------ | -------------
`accountCreationPolicy` | string
`allowedEmailDomains` | Array&lt;string&gt;
`enabledAuthMethods` | Array&lt;string&gt;
`edit` | boolean

## Example

```typescript
import type { ConfigureInitialAccessPolicyRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "accountCreationPolicy": null,
  "allowedEmailDomains": null,
  "enabledAuthMethods": null,
  "edit": null,
} satisfies ConfigureInitialAccessPolicyRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ConfigureInitialAccessPolicyRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)




# GetBrowserSession200Response


## Properties

Name | Type
------------ | -------------
`principalId` | string
`email` | string
`name` | string
`expiresAt` | string
`authMethod` | string
`passwordChangeRequired` | boolean
`systemAdmin` | boolean

## Example

```typescript
import type { GetBrowserSession200Response } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "principalId": null,
  "email": null,
  "name": null,
  "expiresAt": null,
  "authMethod": null,
  "passwordChangeRequired": null,
  "systemAdmin": null,
} satisfies GetBrowserSession200Response

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as GetBrowserSession200Response
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



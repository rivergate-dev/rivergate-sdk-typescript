
# CreateInitialSuperAdministratorRequest


## Properties

Name | Type
------------ | -------------
`firstName` | string
`lastName` | string
`email` | string
`password` | string
`edit` | boolean

## Example

```typescript
import type { CreateInitialSuperAdministratorRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "firstName": null,
  "lastName": null,
  "email": null,
  "password": null,
  "edit": null,
} satisfies CreateInitialSuperAdministratorRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as CreateInitialSuperAdministratorRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



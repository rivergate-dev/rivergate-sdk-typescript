
# HORUSESTEnrollmentInput


## Properties

Name | Type
------------ | -------------
`directoryUrl` | string
`environmentId` | string
`secretId` | string
`username` | string
`policy` | [HORUSPolicy](HORUSPolicy.md)

## Example

```typescript
import type { HORUSESTEnrollmentInput } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "directoryUrl": null,
  "environmentId": null,
  "secretId": null,
  "username": null,
  "policy": null,
} satisfies HORUSESTEnrollmentInput

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSESTEnrollmentInput
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



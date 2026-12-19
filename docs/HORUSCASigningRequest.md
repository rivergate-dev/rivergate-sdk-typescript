
# HORUSCASigningRequest


## Properties

Name | Type
------------ | -------------
`id` | string
`parentCaId` | string
`name` | string
`commonName` | string
`keyAlgorithm` | string
`csrPem` | string
`pathLength` | number
`validityDays` | number
`policy` | [HORUSPolicy](HORUSPolicy.md)
`status` | string
`createdAt` | string

## Example

```typescript
import type { HORUSCASigningRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "parentCaId": null,
  "name": null,
  "commonName": null,
  "keyAlgorithm": null,
  "csrPem": null,
  "pathLength": null,
  "validityDays": null,
  "policy": null,
  "status": null,
  "createdAt": null,
} satisfies HORUSCASigningRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSCASigningRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



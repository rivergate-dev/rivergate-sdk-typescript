
# HORUSCAInput


## Properties

Name | Type
------------ | -------------
`name` | string
`commonName` | string
`keyAlgorithm` | string
`validityDays` | number
`pathLength` | number
`policy` | [HORUSPolicy](HORUSPolicy.md)

## Example

```typescript
import type { HORUSCAInput } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "commonName": null,
  "keyAlgorithm": null,
  "validityDays": null,
  "pathLength": null,
  "policy": null,
} satisfies HORUSCAInput

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSCAInput
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



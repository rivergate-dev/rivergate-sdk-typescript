
# HORUSDNSProviderInput


## Properties

Name | Type
------------ | -------------
`name` | string
`environmentId` | string
`secretId` | string
`zoneId` | string
`zoneName` | string

## Example

```typescript
import type { HORUSDNSProviderInput } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "environmentId": null,
  "secretId": null,
  "zoneId": null,
  "zoneName": null,
} satisfies HORUSDNSProviderInput

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSDNSProviderInput
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



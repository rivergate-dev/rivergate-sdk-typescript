
# ExchangeWorkloadTokenRequest


## Properties

Name | Type
------------ | -------------
`clusterId` | string
`serviceAccountToken` | string
`workloadToken` | string

## Example

```typescript
import type { ExchangeWorkloadTokenRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "clusterId": null,
  "serviceAccountToken": null,
  "workloadToken": null,
} satisfies ExchangeWorkloadTokenRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ExchangeWorkloadTokenRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



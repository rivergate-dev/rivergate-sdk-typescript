
# HORUSBulkRenewRequest


## Properties

Name | Type
------------ | -------------
`certificateId` | string
`csrPem` | string
`acmeAccountId` | string
`dnsProviderId` | string
`challengeType` | string

## Example

```typescript
import type { HORUSBulkRenewRequest } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "certificateId": null,
  "csrPem": null,
  "acmeAccountId": null,
  "dnsProviderId": null,
  "challengeType": null,
} satisfies HORUSBulkRenewRequest

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSBulkRenewRequest
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



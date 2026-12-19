
# HORUSBulkCertificateResultSet


## Properties

Name | Type
------------ | -------------
`results` | [Array&lt;HORUSBulkCertificateResult&gt;](HORUSBulkCertificateResult.md)
`created` | number
`failed` | number

## Example

```typescript
import type { HORUSBulkCertificateResultSet } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "results": null,
  "created": null,
  "failed": null,
} satisfies HORUSBulkCertificateResultSet

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSBulkCertificateResultSet
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



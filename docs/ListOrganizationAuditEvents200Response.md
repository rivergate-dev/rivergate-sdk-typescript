
# ListOrganizationAuditEvents200Response


## Properties

Name | Type
------------ | -------------
`items` | [Array&lt;ListOrganizationAuditEvents200ResponseItemsInner&gt;](ListOrganizationAuditEvents200ResponseItemsInner.md)
`nextBefore` | number

## Example

```typescript
import type { ListOrganizationAuditEvents200Response } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "items": null,
  "nextBefore": null,
} satisfies ListOrganizationAuditEvents200Response

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ListOrganizationAuditEvents200Response
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



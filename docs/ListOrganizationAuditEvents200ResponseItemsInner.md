
# ListOrganizationAuditEvents200ResponseItemsInner


## Properties

Name | Type
------------ | -------------
`id` | string
`sequence` | number
`actorType` | string
`actorId` | string
`action` | string
`resourceType` | string
`resourceId` | string
`outcome` | string
`requestId` | string
`occurredAt` | string
`eventHash` | string

## Example

```typescript
import type { ListOrganizationAuditEvents200ResponseItemsInner } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "sequence": null,
  "actorType": null,
  "actorId": null,
  "action": null,
  "resourceType": null,
  "resourceId": null,
  "outcome": null,
  "requestId": null,
  "occurredAt": null,
  "eventHash": null,
} satisfies ListOrganizationAuditEvents200ResponseItemsInner

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ListOrganizationAuditEvents200ResponseItemsInner
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)




# ListOrganizationKeyMetadata200ResponseItemsInner


## Properties

Name | Type
------------ | -------------
`id` | string
`organizationId` | string
`projectId` | string
`type` | string
`version` | number
`status` | string
`parentKeyId` | string
`parentKeyVersion` | number
`createdAt` | string
`updatedAt` | string

## Example

```typescript
import type { ListOrganizationKeyMetadata200ResponseItemsInner } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "organizationId": null,
  "projectId": null,
  "type": null,
  "version": null,
  "status": null,
  "parentKeyId": null,
  "parentKeyVersion": null,
  "createdAt": null,
  "updatedAt": null,
} satisfies ListOrganizationKeyMetadata200ResponseItemsInner

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ListOrganizationKeyMetadata200ResponseItemsInner
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



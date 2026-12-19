
# ProjectKeyRotationJob


## Properties

Name | Type
------------ | -------------
`id` | string
`organizationId` | string
`projectId` | string
`fromKeyId` | string
`fromKeyVersion` | number
`toKeyId` | string
`toKeyVersion` | number
`status` | string
`processed` | number
`total` | number
`createdAt` | string
`updatedAt` | string
`completedAt` | string

## Example

```typescript
import type { ProjectKeyRotationJob } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "organizationId": null,
  "projectId": null,
  "fromKeyId": null,
  "fromKeyVersion": null,
  "toKeyId": null,
  "toKeyVersion": null,
  "status": null,
  "processed": null,
  "total": null,
  "createdAt": null,
  "updatedAt": null,
  "completedAt": null,
} satisfies ProjectKeyRotationJob

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ProjectKeyRotationJob
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



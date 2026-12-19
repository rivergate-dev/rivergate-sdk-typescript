
# DEKReencryptionJob


## Properties

Name | Type
------------ | -------------
`id` | string
`organizationId` | string
`projectId` | string
`status` | string
`processedCount` | number
`totalCount` | number
`createdAt` | string
`updatedAt` | string
`completedAt` | string

## Example

```typescript
import type { DEKReencryptionJob } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "organizationId": null,
  "projectId": null,
  "status": null,
  "processedCount": null,
  "totalCount": null,
  "createdAt": null,
  "updatedAt": null,
  "completedAt": null,
} satisfies DEKReencryptionJob

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as DEKReencryptionJob
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



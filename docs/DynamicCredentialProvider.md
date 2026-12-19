
# DynamicCredentialProvider


## Properties

Name | Type
------------ | -------------
`id` | string
`organizationId` | string
`projectId` | string
`type` | string
`host` | string
`port` | number
`database` | string
`status` | string
`createdAt` | string
`updatedAt` | string

## Example

```typescript
import type { DynamicCredentialProvider } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "organizationId": null,
  "projectId": null,
  "type": null,
  "host": null,
  "port": null,
  "database": null,
  "status": null,
  "createdAt": null,
  "updatedAt": null,
} satisfies DynamicCredentialProvider

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as DynamicCredentialProvider
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



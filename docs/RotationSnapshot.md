
# RotationSnapshot


## Properties

Name | Type
------------ | -------------
`available` | boolean
`activeProjectKeyJobs` | number
`activeHierarchyKeyJobs` | number
`activeDekReencryptionJobs` | number
`pendingSecretReplacements` | number
`dueSecretPurges` | number
`blockedSecretPurges` | number
`pendingLeaseRevocations` | number
`failedLeasesLastDay` | number

## Example

```typescript
import type { RotationSnapshot } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "available": null,
  "activeProjectKeyJobs": null,
  "activeHierarchyKeyJobs": null,
  "activeDekReencryptionJobs": null,
  "pendingSecretReplacements": null,
  "dueSecretPurges": null,
  "blockedSecretPurges": null,
  "pendingLeaseRevocations": null,
  "failedLeasesLastDay": null,
} satisfies RotationSnapshot

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as RotationSnapshot
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



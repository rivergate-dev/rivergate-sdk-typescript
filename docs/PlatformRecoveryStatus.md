
# PlatformRecoveryStatus


## Properties

Name | Type
------------ | -------------
`enabled` | boolean
`restoreEnabled` | boolean
`toolReady` | boolean
`backupInterval` | string
`backupIntervalSeconds` | number
`retentionCount` | number
`encryption` | string
`encryptionKeyId` | string
`requiredRootKeys` | [Array&lt;PlatformRecoveryStatusRequiredRootKeysInner&gt;](PlatformRecoveryStatusRequiredRootKeysInner.md)
`latestBackupAt` | string
`latestVerifiedAt` | string
`pendingJobs` | number
`recoveryNotice` | string

## Example

```typescript
import type { PlatformRecoveryStatus } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "enabled": null,
  "restoreEnabled": null,
  "toolReady": null,
  "backupInterval": null,
  "backupIntervalSeconds": null,
  "retentionCount": null,
  "encryption": null,
  "encryptionKeyId": null,
  "requiredRootKeys": null,
  "latestBackupAt": null,
  "latestVerifiedAt": null,
  "pendingJobs": null,
  "recoveryNotice": null,
} satisfies PlatformRecoveryStatus

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as PlatformRecoveryStatus
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



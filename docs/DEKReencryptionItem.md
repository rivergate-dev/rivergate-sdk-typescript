
# DEKReencryptionItem


## Properties

Name | Type
------------ | -------------
`environmentId` | string
`secretId` | string
`versionId` | string
`versionNumber` | number
`status` | string

## Example

```typescript
import type { DEKReencryptionItem } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "environmentId": null,
  "secretId": null,
  "versionId": null,
  "versionNumber": null,
  "status": null,
} satisfies DEKReencryptionItem

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as DEKReencryptionItem
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)




# PostgresPoolSnapshot


## Properties

Name | Type
------------ | -------------
`available` | boolean
`total` | number
`acquired` | number
`idle` | number
`max` | number
`acquireCount` | number
`acquireWaitSeconds` | number
`emptyAcquireCount` | number
`cancelledAcquireCount` | number
`newConnections` | number

## Example

```typescript
import type { PostgresPoolSnapshot } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "available": null,
  "total": null,
  "acquired": null,
  "idle": null,
  "max": null,
  "acquireCount": null,
  "acquireWaitSeconds": null,
  "emptyAcquireCount": null,
  "cancelledAcquireCount": null,
  "newConnections": null,
} satisfies PostgresPoolSnapshot

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as PostgresPoolSnapshot
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)




# WorkerJobSnapshot


## Properties

Name | Type
------------ | -------------
`kind` | string
`runs` | number
`failures` | number
`workedBatches` | number
`averageDurationSeconds` | number

## Example

```typescript
import type { WorkerJobSnapshot } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "kind": null,
  "runs": null,
  "failures": null,
  "workedBatches": null,
  "averageDurationSeconds": null,
} satisfies WorkerJobSnapshot

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WorkerJobSnapshot
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



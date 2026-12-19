
# WorkerTelemetry


## Properties

Name | Type
------------ | -------------
`service` | string
`uptimeSeconds` | number
`jobs` | [Array&lt;WorkerJobSnapshot&gt;](WorkerJobSnapshot.md)

## Example

```typescript
import type { WorkerTelemetry } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "service": null,
  "uptimeSeconds": null,
  "jobs": null,
} satisfies WorkerTelemetry

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WorkerTelemetry
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



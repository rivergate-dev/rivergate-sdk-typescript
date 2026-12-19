
# ObservabilityOverview


## Properties

Name | Type
------------ | -------------
`sampledAt` | string
`api` | [ProcessTelemetry](ProcessTelemetry.md)
`components` | [Array&lt;ComponentStatus&gt;](ComponentStatus.md)
`pools` | [PoolSnapshot](PoolSnapshot.md)
`rotation` | [RotationSnapshot](RotationSnapshot.md)
`horus` | [HORUSSnapshot](HORUSSnapshot.md)
`workerTelemetryAvailable` | boolean
`workerTelemetry` | [WorkerTelemetry](WorkerTelemetry.md)
`activeAlerts` | Array&lt;string&gt;

## Example

```typescript
import type { ObservabilityOverview } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "sampledAt": null,
  "api": null,
  "components": null,
  "pools": null,
  "rotation": null,
  "horus": null,
  "workerTelemetryAvailable": null,
  "workerTelemetry": null,
  "activeAlerts": null,
} satisfies ObservabilityOverview

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ObservabilityOverview
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



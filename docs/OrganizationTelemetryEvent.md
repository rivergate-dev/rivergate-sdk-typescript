
# OrganizationTelemetryEvent


## Properties

Name | Type
------------ | -------------
`occurredAt` | string
`component` | string
`action` | string
`outcome` | string
`route` | string
`durationMs` | number
`traceId` | string

## Example

```typescript
import type { OrganizationTelemetryEvent } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "occurredAt": null,
  "component": null,
  "action": null,
  "outcome": null,
  "route": null,
  "durationMs": null,
  "traceId": null,
} satisfies OrganizationTelemetryEvent

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as OrganizationTelemetryEvent
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



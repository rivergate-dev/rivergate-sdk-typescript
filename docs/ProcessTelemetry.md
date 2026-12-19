
# ProcessTelemetry


## Properties

Name | Type
------------ | -------------
`service` | string
`startedAt` | string
`uptimeSeconds` | number
`requestsSinceStart` | number
`serverErrorsSinceStart` | number
`averageRequestSeconds` | number
`otlpExportConfigured` | boolean
`otlpLogsConfigured` | boolean
`otlpMetricsConfigured` | boolean
`otlpTracesConfigured` | boolean
`prometheusScrapeConfigured` | boolean
`secretOperationsSinceStart` | number
`secretFailuresSinceStart` | number
`keyOperationsSinceStart` | number
`keyFailuresSinceStart` | number
`horusOperationsSinceStart` | number
`horusFailuresSinceStart` | number

## Example

```typescript
import type { ProcessTelemetry } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "service": null,
  "startedAt": null,
  "uptimeSeconds": null,
  "requestsSinceStart": null,
  "serverErrorsSinceStart": null,
  "averageRequestSeconds": null,
  "otlpExportConfigured": null,
  "otlpLogsConfigured": null,
  "otlpMetricsConfigured": null,
  "otlpTracesConfigured": null,
  "prometheusScrapeConfigured": null,
  "secretOperationsSinceStart": null,
  "secretFailuresSinceStart": null,
  "keyOperationsSinceStart": null,
  "keyFailuresSinceStart": null,
  "horusOperationsSinceStart": null,
  "horusFailuresSinceStart": null,
} satisfies ProcessTelemetry

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ProcessTelemetry
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



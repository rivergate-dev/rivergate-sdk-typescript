
# OrganizationOSIRISOverview


## Properties

Name | Type
------------ | -------------
`sampledAt` | string
`api` | [{ [key: string]: OrganizationRequestSummary; }](OrganizationRequestSummary.md)
`usageTrend` | [Array&lt;OrganizationDailyUsage&gt;](OrganizationDailyUsage.md)
`anubis` | [{ [key: string]: OrganizationOperationSummary; }](OrganizationOperationSummary.md)
`horus` | [{ [key: string]: OrganizationOperationSummary; }](OrganizationOperationSummary.md)
`authorities` | [Array&lt;OrganizationAuthorityHealth&gt;](OrganizationAuthorityHealth.md)
`expiringAuthorities` | number
`expiredAuthorities` | number
`certificateStatus` | [OrganizationCertificateStatusHealth](OrganizationCertificateStatusHealth.md)
`expiredCertificates` | number
`expiryTimeline` | [Array&lt;CertificateExpiryBucket&gt;](CertificateExpiryBucket.md)
`events` | [Array&lt;OrganizationTelemetryEvent&gt;](OrganizationTelemetryEvent.md)
`components` | [Array&lt;ComponentStatus&gt;](ComponentStatus.md)
`alerts` | Array&lt;string&gt;

## Example

```typescript
import type { OrganizationOSIRISOverview } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "sampledAt": null,
  "api": null,
  "usageTrend": null,
  "anubis": null,
  "horus": null,
  "authorities": null,
  "expiringAuthorities": null,
  "expiredAuthorities": null,
  "certificateStatus": null,
  "expiredCertificates": null,
  "expiryTimeline": null,
  "events": null,
  "components": null,
  "alerts": null,
} satisfies OrganizationOSIRISOverview

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as OrganizationOSIRISOverview
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



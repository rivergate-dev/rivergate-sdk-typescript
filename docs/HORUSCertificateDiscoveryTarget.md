
# HORUSCertificateDiscoveryTarget


## Properties

Name | Type
------------ | -------------
`id` | string
`name` | string
`host` | string
`port` | number
`serverName` | string
`scanStatus` | string
`certificateStatus` | string
`certificateFingerprint` | string
`certificatePem` | string
`certificateChainPem` | string
`notAfter` | string
`lastScanAt` | string
`lastError` | string
`createdAt` | string

## Example

```typescript
import type { HORUSCertificateDiscoveryTarget } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "name": null,
  "host": null,
  "port": null,
  "serverName": null,
  "scanStatus": null,
  "certificateStatus": null,
  "certificateFingerprint": null,
  "certificatePem": null,
  "certificateChainPem": null,
  "notAfter": null,
  "lastScanAt": null,
  "lastError": null,
  "createdAt": null,
} satisfies HORUSCertificateDiscoveryTarget

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSCertificateDiscoveryTarget
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



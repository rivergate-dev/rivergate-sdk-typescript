
# HORUSCertificateAuthority


## Properties

Name | Type
------------ | -------------
`id` | string
`organizationId` | string
`projectId` | string
`parentCaId` | string
`replacesCaId` | string
`name` | string
`type` | string
`keyAlgorithm` | string
`keyProvider` | string
`estEnabled` | boolean
`certificatePem` | string
`certificateChainPem` | string
`pathLength` | number
`policy` | [HORUSPolicy](HORUSPolicy.md)
`status` | string
`notAfter` | string
`createdAt` | string

## Example

```typescript
import type { HORUSCertificateAuthority } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "organizationId": null,
  "projectId": null,
  "parentCaId": null,
  "replacesCaId": null,
  "name": null,
  "type": null,
  "keyAlgorithm": null,
  "keyProvider": null,
  "estEnabled": null,
  "certificatePem": null,
  "certificateChainPem": null,
  "pathLength": null,
  "policy": null,
  "status": null,
  "notAfter": null,
  "createdAt": null,
} satisfies HORUSCertificateAuthority

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSCertificateAuthority
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



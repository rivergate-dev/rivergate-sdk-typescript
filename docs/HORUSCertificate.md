
# HORUSCertificate


## Properties

Name | Type
------------ | -------------
`id` | string
`organizationId` | string
`projectId` | string
`caId` | string
`serialNumber` | string
`certificatePem` | string
`certificateChainPem` | string
`subject` | object
`dnsNames` | Array&lt;string&gt;
`ipAddresses` | Array&lt;string&gt;
`emailAddresses` | Array&lt;string&gt;
`purpose` | string
`ownerPrincipalId` | string
`status` | string
`notBefore` | string
`notAfter` | string
`revokedAt` | string
`revocationReason` | number
`supersedesCertificateId` | string
`provenance` | string
`acmeAccountId` | string
`createdAt` | string

## Example

```typescript
import type { HORUSCertificate } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "organizationId": null,
  "projectId": null,
  "caId": null,
  "serialNumber": null,
  "certificatePem": null,
  "certificateChainPem": null,
  "subject": null,
  "dnsNames": null,
  "ipAddresses": null,
  "emailAddresses": null,
  "purpose": null,
  "ownerPrincipalId": null,
  "status": null,
  "notBefore": null,
  "notAfter": null,
  "revokedAt": null,
  "revocationReason": null,
  "supersedesCertificateId": null,
  "provenance": null,
  "acmeAccountId": null,
  "createdAt": null,
} satisfies HORUSCertificate

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSCertificate
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



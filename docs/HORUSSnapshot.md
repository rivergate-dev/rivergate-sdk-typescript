
# HORUSSnapshot


## Properties

Name | Type
------------ | -------------
`available` | boolean
`activeAuthorities` | number
`activeCertificates` | number
`expiringWithin30Days` | number
`issuedLast24Hours` | number
`renewedLast24Hours` | number
`revokedLast24Hours` | number

## Example

```typescript
import type { HORUSSnapshot } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "available": null,
  "activeAuthorities": null,
  "activeCertificates": null,
  "expiringWithin30Days": null,
  "issuedLast24Hours": null,
  "renewedLast24Hours": null,
  "revokedLast24Hours": null,
} satisfies HORUSSnapshot

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSSnapshot
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



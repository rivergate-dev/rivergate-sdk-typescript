
# HORUSPolicy


## Properties

Name | Type
------------ | -------------
`maxValidityDays` | number
`allowedDns` | Array&lt;string&gt;
`allowedIpCidrs` | Array&lt;string&gt;
`allowedEmailDomains` | Array&lt;string&gt;
`allowIp` | boolean
`allowEmail` | boolean
`allowedEku` | Array&lt;string&gt;
`requiredEku` | Array&lt;string&gt;

## Example

```typescript
import type { HORUSPolicy } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "maxValidityDays": null,
  "allowedDns": null,
  "allowedIpCidrs": null,
  "allowedEmailDomains": null,
  "allowIp": null,
  "allowEmail": null,
  "allowedEku": null,
  "requiredEku": null,
} satisfies HORUSPolicy

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HORUSPolicy
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



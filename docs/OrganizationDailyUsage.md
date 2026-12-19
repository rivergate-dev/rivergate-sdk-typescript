
# OrganizationDailyUsage


## Properties

Name | Type
------------ | -------------
`date` | string
`component` | string
`requests` | number

## Example

```typescript
import type { OrganizationDailyUsage } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "date": null,
  "component": null,
  "requests": null,
} satisfies OrganizationDailyUsage

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as OrganizationDailyUsage
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



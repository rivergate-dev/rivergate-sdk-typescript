
# RedisPoolSnapshot


## Properties

Name | Type
------------ | -------------
`available` | boolean
`total` | number
`idle` | number
`pending` | number
`hits` | number
`misses` | number
`timeouts` | number
`waitSeconds` | number

## Example

```typescript
import type { RedisPoolSnapshot } from '@rivergate-dev/sdk'

// TODO: Update the object below with actual values
const example = {
  "available": null,
  "total": null,
  "idle": null,
  "pending": null,
  "hits": null,
  "misses": null,
  "timeouts": null,
  "waitSeconds": null,
} satisfies RedisPoolSnapshot

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as RedisPoolSnapshot
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)



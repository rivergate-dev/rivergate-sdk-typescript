# DefaultApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getOpenAPISpecification**](DefaultApi.md#getopenapispecification) | **GET** /openapi.yaml | Download this OpenAPI document |
| [**healthLiveness**](DefaultApi.md#healthliveness) | **GET** /health/live | Check whether the API process is alive |
| [**healthReadiness**](DefaultApi.md#healthreadiness) | **GET** /health/ready | Check whether PostgreSQL and Redis are ready |



## getOpenAPISpecification

> getOpenAPISpecification()

Download this OpenAPI document

### Example

```ts
import {
  Configuration,
  DefaultApi,
} from '@rivergate-dev/sdk';
import type { GetOpenAPISpecificationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new DefaultApi();

  try {
    const data = await api.getOpenAPISpecification();
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters

This endpoint does not need any parameter.

### Return type

`void` (Empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: Not defined


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OpenAPI YAML |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## healthLiveness

> healthLiveness()

Check whether the API process is alive

### Example

```ts
import {
  Configuration,
  DefaultApi,
} from '@rivergate-dev/sdk';
import type { HealthLivenessRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new DefaultApi();

  try {
    const data = await api.healthLiveness();
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters

This endpoint does not need any parameter.

### Return type

`void` (Empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: Not defined


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Process is alive |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## healthReadiness

> healthReadiness()

Check whether PostgreSQL and Redis are ready

### Example

```ts
import {
  Configuration,
  DefaultApi,
} from '@rivergate-dev/sdk';
import type { HealthReadinessRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new DefaultApi();

  try {
    const data = await api.healthReadiness();
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters

This endpoint does not need any parameter.

### Return type

`void` (Empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Required dependencies are ready |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


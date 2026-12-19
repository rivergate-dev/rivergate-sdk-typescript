# PlatformOperationsApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getInstanceAccessPolicy**](PlatformOperationsApi.md#getinstanceaccesspolicy) | **GET** /api/v1/system/access-policy | Read instance-wide account creation policy |
| [**getSystemObservabilityOverview**](PlatformOperationsApi.md#getsystemobservabilityoverview) | **GET** /api/v1/system/observability | Read deployment-wide Rivergate service health |
| [**updateInstanceAccessPolicy**](PlatformOperationsApi.md#updateinstanceaccesspolicyoperation) | **PUT** /api/v1/system/access-policy | Update instance-wide account creation policy |



## getInstanceAccessPolicy

> getInstanceAccessPolicy()

Read instance-wide account creation policy

Restricted to human system administrators. Reports provider availability but no credentials.

### Example

```ts
import {
  Configuration,
  PlatformOperationsApi,
} from '@rivergate-dev/sdk';
import type { GetInstanceAccessPolicyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new PlatformOperationsApi(config);

  try {
    const data = await api.getInstanceAccessPolicy();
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

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Access policy and sanitized authentication method status |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getSystemObservabilityOverview

> ObservabilityOverview getSystemObservabilityOverview()

Read deployment-wide Rivergate service health

Restricted to Rivergate system administrators. This deployment-level view is separate from organization-scoped OSIRIS dashboards.

### Example

```ts
import {
  Configuration,
  PlatformOperationsApi,
} from '@rivergate-dev/sdk';
import type { GetSystemObservabilityOverviewRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new PlatformOperationsApi(config);

  try {
    const data = await api.getSystemObservabilityOverview();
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

[**ObservabilityOverview**](ObservabilityOverview.md)

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Live component health, API process counters, PostgreSQL and Redis pool snapshots, aggregate rotation state and worker job outcomes |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## updateInstanceAccessPolicy

> updateInstanceAccessPolicy(updateInstanceAccessPolicyRequest, xCSRFToken)

Update instance-wide account creation policy

### Example

```ts
import {
  Configuration,
  PlatformOperationsApi,
} from '@rivergate-dev/sdk';
import type { UpdateInstanceAccessPolicyOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new PlatformOperationsApi(config);

  const body = {
    // UpdateInstanceAccessPolicyRequest
    updateInstanceAccessPolicyRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies UpdateInstanceAccessPolicyOperationRequest;

  try {
    const data = await api.updateInstanceAccessPolicy(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **updateInstanceAccessPolicyRequest** | [UpdateInstanceAccessPolicyRequest](UpdateInstanceAccessPolicyRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

`void` (Empty response body)

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Access policy updated and audited |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **409** | Provider configuration does not permit this selection |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


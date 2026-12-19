# OSIRISObservabilityApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getOrganizationOSIRISOverview**](OSIRISObservabilityApi.md#getorganizationosirisoverview) | **GET** /api/v1/organizations/{organization}/osiris/overview | Read organization-scoped ANUBIS, HORUS and API telemetry |



## getOrganizationOSIRISOverview

> OrganizationOSIRISOverview getOrganizationOSIRISOverview(organization)

Read organization-scoped ANUBIS, HORUS and API telemetry

Requires the observability.read organization action. The server authorizes the principal against the organization before querying tenant-filtered history. Secret values, actor IDs, resource IDs and credentials are never returned.

### Example

```ts
import {
  Configuration,
  OSIRISObservabilityApi,
} from '@rivergate-dev/sdk';
import type { GetOrganizationOSIRISOverviewRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OSIRISObservabilityApi(config);

  const body = {
    // string
    organization: organization_example,
  } satisfies GetOrganizationOSIRISOverviewRequest;

  try {
    const data = await api.getOrganizationOSIRISOverview(body);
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
| **organization** | `string` |  | [Defaults to `undefined`] |

### Return type

[**OrganizationOSIRISOverview**](OrganizationOSIRISOverview.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Organization-scoped telemetry |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


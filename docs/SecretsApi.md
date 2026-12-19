# SecretsApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getSecretRetentionPolicy**](SecretsApi.md#getsecretretentionpolicy) | **GET** /api/v1/organizations/{organization}/projects/{project}/secret-retention | Read project secret retention policy |
| [**setSecretRetentionPolicy**](SecretsApi.md#setsecretretentionpolicyoperation) | **PUT** /api/v1/organizations/{organization}/projects/{project}/secret-retention | Configure project secret retention |



## getSecretRetentionPolicy

> SecretRetentionPolicy getSecretRetentionPolicy(organization, project)

Read project secret retention policy

Requires project key-management permission. The default retention is 90 days when no project override is configured.

### Example

```ts
import {
  Configuration,
  SecretsApi,
} from '@rivergate-dev/sdk';
import type { GetSecretRetentionPolicyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new SecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies GetSecretRetentionPolicyRequest;

  try {
    const data = await api.getSecretRetentionPolicy(body);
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
| **project** | `string` |  | [Defaults to `undefined`] |

### Return type

[**SecretRetentionPolicy**](SecretRetentionPolicy.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Project retention policy |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## setSecretRetentionPolicy

> SecretRetentionPolicy setSecretRetentionPolicy(organization, project, setSecretRetentionPolicyRequest, xCSRFToken)

Configure project secret retention

Requires project key-management permission. Soft-deleted secret metadata and ciphertext become eligible for live-database purge after this many days. Purged data may still exist in database backups until their retention period expires.

### Example

```ts
import {
  Configuration,
  SecretsApi,
} from '@rivergate-dev/sdk';
import type { SetSecretRetentionPolicyOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new SecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // SetSecretRetentionPolicyRequest
    setSecretRetentionPolicyRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies SetSecretRetentionPolicyOperationRequest;

  try {
    const data = await api.setSecretRetentionPolicy(body);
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
| **project** | `string` |  | [Defaults to `undefined`] |
| **setSecretRetentionPolicyRequest** | [SetSecretRetentionPolicyRequest](SetSecretRetentionPolicyRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**SecretRetentionPolicy**](SecretRetentionPolicy.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Updated project retention policy |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


# ANUBISSecretsApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createSecret**](ANUBISSecretsApi.md#createsecretoperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets | Create secret |
| [**deleteSecret**](ANUBISSecretsApi.md#deletesecret) | **DELETE** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret} | Delete secret |
| [**deleteSecretRotationPolicy**](ANUBISSecretsApi.md#deletesecretrotationpolicy) | **DELETE** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret}/rotation-policy | Delete secret rotation policy |
| [**getSecretMetadata**](ANUBISSecretsApi.md#getsecretmetadata) | **GET** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret} | Get secret metadata |
| [**getSecretRotationPolicy**](ANUBISSecretsApi.md#getsecretrotationpolicy) | **GET** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret}/rotation-policy | Get secret rotation policy |
| [**listSecretRotationRequests**](ANUBISSecretsApi.md#listsecretrotationrequests) | **GET** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret}/rotation-requests | List secret rotation requests |
| [**listSecretVersions**](ANUBISSecretsApi.md#listsecretversions) | **GET** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret}/versions | List secret versions |
| [**listSecrets**](ANUBISSecretsApi.md#listsecrets) | **GET** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets | List secrets |
| [**readCurrentSecretValue**](ANUBISSecretsApi.md#readcurrentsecretvalue) | **GET** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret}/value | Read current secret value |
| [**readSecretVersion**](ANUBISSecretsApi.md#readsecretversion) | **GET** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret}/versions/{version} | Read secret version |
| [**rollbackSecret**](ANUBISSecretsApi.md#rollbacksecretoperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret}/rollback | Rollback secret |
| [**setSecretRotationPolicy**](ANUBISSecretsApi.md#setsecretrotationpolicyoperation) | **PUT** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret}/rotation-policy | Set secret rotation policy |
| [**updateSecret**](ANUBISSecretsApi.md#updatesecret) | **PUT** /api/v1/organizations/{organization}/projects/{project}/environments/{environment}/secrets/{secret} | Update secret |



## createSecret

> { [key: string]: any; } createSecret(organization, project, environment, createSecretRequest, xCSRFToken)

Create secret

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { CreateSecretOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // CreateSecretRequest
    createSecretRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateSecretOperationRequest;

  try {
    const data = await api.createSecret(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **createSecretRequest** | [CreateSecretRequest](CreateSecretRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

**{ [key: string]: any; }**

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Resource created |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## deleteSecret

> deleteSecret(organization, project, environment, secret, xCSRFToken)

Delete secret

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { DeleteSecretRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies DeleteSecretRequest;

  try {
    const data = await api.deleteSecret(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

`void` (Empty response body)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Secret soft-deleted |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## deleteSecretRotationPolicy

> deleteSecretRotationPolicy(organization, project, environment, secret, xCSRFToken)

Delete secret rotation policy

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { DeleteSecretRotationPolicyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies DeleteSecretRotationPolicyRequest;

  try {
    const data = await api.deleteSecretRotationPolicy(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

`void` (Empty response body)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Rotation schedule removed and pending request cancelled |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getSecretMetadata

> { [key: string]: any; } getSecretMetadata(organization, project, environment, secret)

Get secret metadata

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { GetSecretMetadataRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
  } satisfies GetSecretMetadataRequest;

  try {
    const data = await api.getSecretMetadata(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |

### Return type

**{ [key: string]: any; }**

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Resource metadata |  -  |
| **404** | Resource not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getSecretRotationPolicy

> SecretRotationPolicy getSecretRotationPolicy(organization, project, environment, secret)

Get secret rotation policy

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { GetSecretRotationPolicyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
  } satisfies GetSecretRotationPolicyRequest;

  try {
    const data = await api.getSecretRotationPolicy(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |

### Return type

[**SecretRotationPolicy**](SecretRotationPolicy.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Rotation schedule |  -  |
| **404** | Resource not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listSecretRotationRequests

> ListSecretRotationRequests200Response listSecretRotationRequests(organization, project, environment, secret)

List secret rotation requests

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { ListSecretRotationRequestsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
  } satisfies ListSecretRotationRequestsRequest;

  try {
    const data = await api.listSecretRotationRequests(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |

### Return type

[**ListSecretRotationRequests200Response**](ListSecretRotationRequests200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Recent rotation requests for this secret |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listSecretVersions

> InlineObject listSecretVersions(organization, project, environment, secret, before, limit)

List secret versions

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { ListSecretVersionsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
    // number (optional)
    before: 56,
    // number (optional)
    limit: 56,
  } satisfies ListSecretVersionsRequest;

  try {
    const data = await api.listSecretVersions(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |
| **before** | `number` |  | [Optional] [Defaults to `undefined`] |
| **limit** | `number` |  | [Optional] [Defaults to `undefined`] |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Collection result |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listSecrets

> InlineObject listSecrets(organization, project, environment, cursor, limit)

List secrets

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { ListSecretsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string (optional)
    cursor: cursor_example,
    // number (optional)
    limit: 56,
  } satisfies ListSecretsRequest;

  try {
    const data = await api.listSecrets(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **cursor** | `string` |  | [Optional] [Defaults to `undefined`] |
| **limit** | `number` |  | [Optional] [Defaults to `undefined`] |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Collection result |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## readCurrentSecretValue

> SecretValue readCurrentSecretValue(organization, project, environment, secret)

Read current secret value

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { ReadCurrentSecretValueRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
  } satisfies ReadCurrentSecretValueRequest;

  try {
    const data = await api.readCurrentSecretValue(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |

### Return type

[**SecretValue**](SecretValue.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Current secret value after the durable read audit commits |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## readSecretVersion

> SecretValue readSecretVersion(organization, project, environment, secret, version)

Read secret version

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { ReadSecretVersionRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
    // number
    version: 56,
  } satisfies ReadSecretVersionRequest;

  try {
    const data = await api.readSecretVersion(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |
| **version** | `number` |  | [Defaults to `undefined`] |

### Return type

[**SecretValue**](SecretValue.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Secret value after the durable read audit commits |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## rollbackSecret

> { [key: string]: any; } rollbackSecret(organization, project, environment, secret, rollbackSecretRequest, xCSRFToken)

Rollback secret

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { RollbackSecretOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
    // RollbackSecretRequest
    rollbackSecretRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RollbackSecretOperationRequest;

  try {
    const data = await api.rollbackSecret(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |
| **rollbackSecretRequest** | [RollbackSecretRequest](RollbackSecretRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

**{ [key: string]: any; }**

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Resource created |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## setSecretRotationPolicy

> SecretRotationPolicy setSecretRotationPolicy(organization, project, environment, secret, setSecretRotationPolicyRequest, xCSRFToken)

Set secret rotation policy

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { SetSecretRotationPolicyOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
    // SetSecretRotationPolicyRequest
    setSecretRotationPolicyRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies SetSecretRotationPolicyOperationRequest;

  try {
    const data = await api.setSecretRotationPolicy(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |
| **setSecretRotationPolicyRequest** | [SetSecretRotationPolicyRequest](SetSecretRotationPolicyRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**SecretRotationPolicy**](SecretRotationPolicy.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Rotation schedule saved |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## updateSecret

> { [key: string]: any; } updateSecret(organization, project, environment, secret, createSecretRequest, xCSRFToken)

Update secret

### Example

```ts
import {
  Configuration,
  ANUBISSecretsApi,
} from '@rivergate-dev/sdk';
import type { UpdateSecretRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISSecretsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string
    secret: secret_example,
    // CreateSecretRequest
    createSecretRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies UpdateSecretRequest;

  try {
    const data = await api.updateSecret(body);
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
| **environment** | `string` |  | [Defaults to `undefined`] |
| **secret** | `string` |  | [Defaults to `undefined`] |
| **createSecretRequest** | [CreateSecretRequest](CreateSecretRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

**{ [key: string]: any; }**

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Resource metadata |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


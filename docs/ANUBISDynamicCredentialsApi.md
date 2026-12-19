# ANUBISDynamicCredentialsApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getDynamicCredentialLease**](ANUBISDynamicCredentialsApi.md#getdynamiccredentiallease) | **GET** /api/v1/organizations/{organization}/projects/{project}/dynamic-credential-leases/{lease} | Read lease metadata |
| [**issueDynamicCredential**](ANUBISDynamicCredentialsApi.md#issuedynamiccredentialoperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/dynamic-credential-providers/{provider}/leases | Issue a dynamic credential with a time-limited lease |
| [**listDynamicCredentialLeases**](ANUBISDynamicCredentialsApi.md#listdynamiccredentialleases) | **GET** /api/v1/organizations/{organization}/projects/{project}/dynamic-credential-leases | List recent project dynamic credential leases |
| [**listDynamicCredentialProviders**](ANUBISDynamicCredentialsApi.md#listdynamiccredentialproviders) | **GET** /api/v1/organizations/{organization}/projects/{project}/dynamic-credential-providers | List dynamic credential providers |
| [**registerDynamicCredentialProvider**](ANUBISDynamicCredentialsApi.md#registerdynamiccredentialprovideroperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/dynamic-credential-providers | Register a dynamic credential target |
| [**renewDynamicCredential**](ANUBISDynamicCredentialsApi.md#renewdynamiccredential) | **POST** /api/v1/organizations/{organization}/projects/{project}/dynamic-credential-leases/{lease}/renew | Rotate the password and extend an active lease |
| [**revokeDynamicCredential**](ANUBISDynamicCredentialsApi.md#revokedynamiccredential) | **DELETE** /api/v1/organizations/{organization}/projects/{project}/dynamic-credential-leases/{lease} | Revoke a lease immediately |



## getDynamicCredentialLease

> DynamicCredentialLease getDynamicCredentialLease(organization, project, lease)

Read lease metadata

### Example

```ts
import {
  Configuration,
  ANUBISDynamicCredentialsApi,
} from '@rivergate-dev/sdk';
import type { GetDynamicCredentialLeaseRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISDynamicCredentialsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    lease: lease_example,
  } satisfies GetDynamicCredentialLeaseRequest;

  try {
    const data = await api.getDynamicCredentialLease(body);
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
| **lease** | `string` |  | [Defaults to `undefined`] |

### Return type

[**DynamicCredentialLease**](DynamicCredentialLease.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lease metadata without credential material |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## issueDynamicCredential

> IssuedDynamicCredential issueDynamicCredential(idempotencyKey, organization, project, provider, issueDynamicCredentialRequest, xCSRFToken)

Issue a dynamic credential with a time-limited lease

Requires secret-write permission. The generated password is returned once and never stored by Rivergate. Default duration is 3600 seconds and the hard maximum is 86400 seconds. PostgreSQL login expiry is followed by asynchronous role revocation and session termination; Redis ACL users, MongoDB users and MySQL users are asynchronously removed by the worker.

### Example

```ts
import {
  Configuration,
  ANUBISDynamicCredentialsApi,
} from '@rivergate-dev/sdk';
import type { IssueDynamicCredentialOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISDynamicCredentialsApi(config);

  const body = {
    // string | Caller-generated key for safe operation retries; the same key cannot issue a second credential.
    idempotencyKey: idempotencyKey_example,
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    provider: provider_example,
    // IssueDynamicCredentialRequest
    issueDynamicCredentialRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies IssueDynamicCredentialOperationRequest;

  try {
    const data = await api.issueDynamicCredential(body);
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
| **idempotencyKey** | `string` | Caller-generated key for safe operation retries; the same key cannot issue a second credential. | [Defaults to `undefined`] |
| **organization** | `string` |  | [Defaults to `undefined`] |
| **project** | `string` |  | [Defaults to `undefined`] |
| **provider** | `string` |  | [Defaults to `undefined`] |
| **issueDynamicCredentialRequest** | [IssueDynamicCredentialRequest](IssueDynamicCredentialRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**IssuedDynamicCredential**](IssuedDynamicCredential.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Credential issued after its durable audit event committed |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listDynamicCredentialLeases

> DynamicCredentialLeaseItems listDynamicCredentialLeases(organization, project, limit)

List recent project dynamic credential leases

Requires project metadata access. Returns lease lifecycle metadata only; credential passwords are never stored or returned by this operation.

### Example

```ts
import {
  Configuration,
  ANUBISDynamicCredentialsApi,
} from '@rivergate-dev/sdk';
import type { ListDynamicCredentialLeasesRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISDynamicCredentialsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // number (optional)
    limit: 56,
  } satisfies ListDynamicCredentialLeasesRequest;

  try {
    const data = await api.listDynamicCredentialLeases(body);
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
| **limit** | `number` |  | [Optional] [Defaults to `100`] |

### Return type

[**DynamicCredentialLeaseItems**](DynamicCredentialLeaseItems.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Recent lease metadata |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listDynamicCredentialProviders

> DynamicCredentialProviderList listDynamicCredentialProviders(organization, project)

List dynamic credential providers

Requires project metadata access. Provider credentials are never returned.

### Example

```ts
import {
  Configuration,
  ANUBISDynamicCredentialsApi,
} from '@rivergate-dev/sdk';
import type { ListDynamicCredentialProvidersRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISDynamicCredentialsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies ListDynamicCredentialProvidersRequest;

  try {
    const data = await api.listDynamicCredentialProviders(body);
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

[**DynamicCredentialProviderList**](DynamicCredentialProviderList.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Dynamic credential provider metadata; target credentials are never returned. |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## registerDynamicCredentialProvider

> { [key: string]: any; } registerDynamicCredentialProvider(organization, project, registerDynamicCredentialProviderRequest, xCSRFToken)

Register a dynamic credential target

Requires project key-management permission. Provider configuration is organization-KEK-wrapped and encrypted at rest. PostgreSQL targets are checked for verified TLS, safe parameter logging, and installed provider functions. Redis targets use ACL users restricted to a key prefix and command allowlist. MongoDB users receive database-scoped read or readWrite roles over verified TLS. MySQL users receive database-scoped SELECT, INSERT, UPDATE and DELETE privileges over verified TLS. Lease expiry and revocation require the Rivergate worker.

### Example

```ts
import {
  Configuration,
  ANUBISDynamicCredentialsApi,
} from '@rivergate-dev/sdk';
import type { RegisterDynamicCredentialProviderOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISDynamicCredentialsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // RegisterDynamicCredentialProviderRequest
    registerDynamicCredentialProviderRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RegisterDynamicCredentialProviderOperationRequest;

  try {
    const data = await api.registerDynamicCredentialProvider(body);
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
| **registerDynamicCredentialProviderRequest** | [RegisterDynamicCredentialProviderRequest](RegisterDynamicCredentialProviderRequest.md) |  | |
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
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## renewDynamicCredential

> IssuedDynamicCredential renewDynamicCredential(idempotencyKey, organization, project, lease, issueDynamicCredentialRequest, xCSRFToken)

Rotate the password and extend an active lease

Requires secret-write permission from the lease owner. The replacement password is returned once and is never stored by Rivergate.

### Example

```ts
import {
  Configuration,
  ANUBISDynamicCredentialsApi,
} from '@rivergate-dev/sdk';
import type { RenewDynamicCredentialRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISDynamicCredentialsApi(config);

  const body = {
    // string | Caller-generated key for safe operation retries; the same key cannot issue a second credential.
    idempotencyKey: idempotencyKey_example,
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    lease: lease_example,
    // IssueDynamicCredentialRequest
    issueDynamicCredentialRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RenewDynamicCredentialRequest;

  try {
    const data = await api.renewDynamicCredential(body);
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
| **idempotencyKey** | `string` | Caller-generated key for safe operation retries; the same key cannot issue a second credential. | [Defaults to `undefined`] |
| **organization** | `string` |  | [Defaults to `undefined`] |
| **project** | `string` |  | [Defaults to `undefined`] |
| **lease** | `string` |  | [Defaults to `undefined`] |
| **issueDynamicCredentialRequest** | [IssueDynamicCredentialRequest](IssueDynamicCredentialRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**IssuedDynamicCredential**](IssuedDynamicCredential.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Renewed credential after its durable audit event committed |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## revokeDynamicCredential

> DynamicCredentialLease revokeDynamicCredential(idempotencyKey, organization, project, lease, xCSRFToken)

Revoke a lease immediately

### Example

```ts
import {
  Configuration,
  ANUBISDynamicCredentialsApi,
} from '@rivergate-dev/sdk';
import type { RevokeDynamicCredentialRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISDynamicCredentialsApi(config);

  const body = {
    // string | Caller-generated key for safe operation retries; the same key cannot issue a second credential.
    idempotencyKey: idempotencyKey_example,
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    lease: lease_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RevokeDynamicCredentialRequest;

  try {
    const data = await api.revokeDynamicCredential(body);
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
| **idempotencyKey** | `string` | Caller-generated key for safe operation retries; the same key cannot issue a second credential. | [Defaults to `undefined`] |
| **organization** | `string` |  | [Defaults to `undefined`] |
| **project** | `string` |  | [Defaults to `undefined`] |
| **lease** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**DynamicCredentialLease**](DynamicCredentialLease.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Revoked lease metadata |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


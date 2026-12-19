# AuthenticationApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**changeLocalAdministratorPassword**](AuthenticationApi.md#changelocaladministratorpasswordoperation) | **POST** /auth/local/password | Change local administrator password |
| [**completeOIDCLogin**](AuthenticationApi.md#completeoidclogin) | **GET** /auth/oidc/callback | OIDC provider callback |
| [**configureOIDCProvider**](AuthenticationApi.md#configureoidcprovideroperation) | **PUT** /auth/oidc/provider | Configure OIDC provider |
| [**configureWorkloadTrust**](AuthenticationApi.md#configureworkloadtrustoperation) | **PUT** /auth/workload/clusters/{cluster} | Configure explicit issuer and JWKS trust for a workload trust ID |
| [**createAPIToken**](AuthenticationApi.md#createapitokenoperation) | **POST** /auth/tokens | Create a personal API token; its value is returned once |
| [**disableWorkloadIdentityMapping**](AuthenticationApi.md#disableworkloadidentitymapping) | **DELETE** /auth/workload/clusters/{cluster}/mappings/{mapping} | Disable a workload mapping and revoke its active Rivergate tokens |
| [**disableWorkloadTrust**](AuthenticationApi.md#disableworkloadtrust) | **DELETE** /auth/workload/clusters/{cluster} | Disable a workload trust ID and reject its token exchanges |
| [**exchangeWorkloadToken**](AuthenticationApi.md#exchangeworkloadtokenoperation) | **POST** /auth/workload/token-exchange | Exchange a trusted workload OIDC JWT for a five-minute Rivergate token |
| [**getBrowserSession**](AuthenticationApi.md#getbrowsersession) | **GET** /auth/session | Get the current browser identity |
| [**getOIDCProviderConfiguration**](AuthenticationApi.md#getoidcproviderconfiguration) | **GET** /auth/oidc/provider | Get OIDC provider configuration |
| [**getOIDCSignInStatus**](AuthenticationApi.md#getoidcsigninstatus) | **GET** /auth/oidc/status | Check whether browser OIDC sign-in is configured |
| [**grantOIDCSystemAdministrator**](AuthenticationApi.md#grantoidcsystemadministrator) | **POST** /auth/identities/{principal}/system-admin | Grant OIDC system administrator |
| [**listAPITokens**](AuthenticationApi.md#listapitokens) | **GET** /auth/tokens | List the current user\&#39;s token metadata |
| [**listRivergateIdentities**](AuthenticationApi.md#listrivergateidentities) | **GET** /auth/identities | List rivergate identities |
| [**listWorkloadMappings**](AuthenticationApi.md#listworkloadmappings) | **GET** /auth/workload/clusters/{cluster}/mappings | List exact workload identity mappings |
| [**listWorkloadTrust**](AuthenticationApi.md#listworkloadtrust) | **GET** /auth/workload/clusters | List configured workload issuer trust |
| [**loginLocalAdministrator**](AuthenticationApi.md#loginlocaladministratoroperation) | **POST** /auth/local/login | Sign in with the local bootstrap or explicitly activated recovery account |
| [**logoutBrowserSession**](AuthenticationApi.md#logoutbrowsersession) | **POST** /auth/logout | Logout browser session |
| [**mapWorkloadIdentity**](AuthenticationApi.md#mapworkloadidentityoperation) | **POST** /auth/workload/clusters/{cluster}/mappings | Map an exact OIDC subject or Kubernetes ServiceAccount UID to a machine principal |
| [**revokeAPIToken**](AuthenticationApi.md#revokeapitoken) | **DELETE** /auth/tokens/{token} | Revoke API token |
| [**setOIDCIdentityStatus**](AuthenticationApi.md#setoidcidentitystatusoperation) | **PUT** /auth/identities/{principal}/status | Set OIDC identity status |
| [**startOIDCLogin**](AuthenticationApi.md#startoidclogin) | **GET** /auth/oidc/login | Start browser OIDC sign-in |



## changeLocalAdministratorPassword

> changeLocalAdministratorPassword(changeLocalAdministratorPasswordRequest, xCSRFToken)

Change local administrator password

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { ChangeLocalAdministratorPasswordOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // ChangeLocalAdministratorPasswordRequest
    changeLocalAdministratorPasswordRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ChangeLocalAdministratorPasswordOperationRequest;

  try {
    const data = await api.changeLocalAdministratorPassword(body);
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
| **changeLocalAdministratorPasswordRequest** | [ChangeLocalAdministratorPasswordRequest](ChangeLocalAdministratorPasswordRequest.md) |  | |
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
| **204** | Password changed; sign in again |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## completeOIDCLogin

> completeOIDCLogin()

OIDC provider callback

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { CompleteOIDCLoginRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new AuthenticationApi();

  try {
    const data = await api.completeOIDCLogin();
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
| **303** | Browser session established; redirect to dashboard |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## configureOIDCProvider

> configureOIDCProvider(configureOIDCProviderRequest, xCSRFToken)

Configure OIDC provider

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { ConfigureOIDCProviderOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // ConfigureOIDCProviderRequest
    configureOIDCProviderRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ConfigureOIDCProviderOperationRequest;

  try {
    const data = await api.configureOIDCProvider(body);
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
| **configureOIDCProviderRequest** | [ConfigureOIDCProviderRequest](ConfigureOIDCProviderRequest.md) |  | |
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
| **200** | Provider configured; client secret is never returned |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## configureWorkloadTrust

> configureWorkloadTrust(cluster, configureWorkloadTrustRequest, xCSRFToken)

Configure explicit issuer and JWKS trust for a workload trust ID

HTTPS issuer and JWKS URLs only. Supports Kubernetes, cloud provider OIDC and other JWT workloads. Updating trust revokes previously issued workload tokens for that ID.

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { ConfigureWorkloadTrustOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // string
    cluster: cluster_example,
    // ConfigureWorkloadTrustRequest
    configureWorkloadTrustRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ConfigureWorkloadTrustOperationRequest;

  try {
    const data = await api.configureWorkloadTrust(body);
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
| **cluster** | `string` |  | [Defaults to `undefined`] |
| **configureWorkloadTrustRequest** | [ConfigureWorkloadTrustRequest](ConfigureWorkloadTrustRequest.md) |  | |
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
| **200** | Trust saved and audited |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createAPIToken

> CreateAPIToken201Response createAPIToken(createAPITokenRequest, xCSRFToken)

Create a personal API token; its value is returned once

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { CreateAPITokenOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // CreateAPITokenRequest
    createAPITokenRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateAPITokenOperationRequest;

  try {
    const data = await api.createAPIToken(body);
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
| **createAPITokenRequest** | [CreateAPITokenRequest](CreateAPITokenRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**CreateAPIToken201Response**](CreateAPIToken201Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Token issued after its audit record commits |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## disableWorkloadIdentityMapping

> disableWorkloadIdentityMapping(cluster, mapping, xCSRFToken)

Disable a workload mapping and revoke its active Rivergate tokens

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { DisableWorkloadIdentityMappingRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // string
    cluster: cluster_example,
    // string
    mapping: mapping_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies DisableWorkloadIdentityMappingRequest;

  try {
    const data = await api.disableWorkloadIdentityMapping(body);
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
| **cluster** | `string` |  | [Defaults to `undefined`] |
| **mapping** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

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
| **204** | Mapping disabled and tokens revoked |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## disableWorkloadTrust

> disableWorkloadTrust(cluster, xCSRFToken)

Disable a workload trust ID and reject its token exchanges

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { DisableWorkloadTrustRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // string
    cluster: cluster_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies DisableWorkloadTrustRequest;

  try {
    const data = await api.disableWorkloadTrust(body);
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
| **cluster** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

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
| **204** | Trust disabled and issued tokens revoked |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## exchangeWorkloadToken

> WorkloadToken exchangeWorkloadToken(exchangeWorkloadTokenRequest)

Exchange a trusted workload OIDC JWT for a five-minute Rivergate token

Rivergate validates the exact configured issuer, JWKS signature, audience and time bounds. Authorization requires an active exact OIDC subject mapping or a Kubernetes namespace, ServiceAccount name and UID mapping. The exchange is durably audited before the opaque token is returned. TokenReview is not used. The legacy service_account_token field remains supported for Kubernetes clients.

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { ExchangeWorkloadTokenOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new AuthenticationApi();

  const body = {
    // ExchangeWorkloadTokenRequest
    exchangeWorkloadTokenRequest: ...,
  } satisfies ExchangeWorkloadTokenOperationRequest;

  try {
    const data = await api.exchangeWorkloadToken(body);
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
| **exchangeWorkloadTokenRequest** | [ExchangeWorkloadTokenRequest](ExchangeWorkloadTokenRequest.md) |  | |

### Return type

[**WorkloadToken**](WorkloadToken.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Opaque bearer token returned once; expires in five minutes |  -  |
| **400** | Request is invalid |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getBrowserSession

> GetBrowserSession200Response getBrowserSession()

Get the current browser identity

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { GetBrowserSessionRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  try {
    const data = await api.getBrowserSession();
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

[**GetBrowserSession200Response**](GetBrowserSession200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Active session identity |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getOIDCProviderConfiguration

> getOIDCProviderConfiguration()

Get OIDC provider configuration

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { GetOIDCProviderConfigurationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  try {
    const data = await api.getOIDCProviderConfiguration();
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
| **200** | OIDC metadata without the client secret |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getOIDCSignInStatus

> GetOIDCSignInStatus200Response getOIDCSignInStatus()

Check whether browser OIDC sign-in is configured

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { GetOIDCSignInStatusRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new AuthenticationApi();

  try {
    const data = await api.getOIDCSignInStatus();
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

[**GetOIDCSignInStatus200Response**](GetOIDCSignInStatus200Response.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OIDC sign-in availability without provider credentials |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## grantOIDCSystemAdministrator

> grantOIDCSystemAdministrator(principal, xCSRFToken)

Grant OIDC system administrator

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { GrantOIDCSystemAdministratorRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // string
    principal: principal_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies GrantOIDCSystemAdministratorRequest;

  try {
    const data = await api.grantOIDCSystemAdministrator(body);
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
| **principal** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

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
| **204** | Role granted and normal local login disabled |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **409** | Target identity is unavailable |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listAPITokens

> ListAPITokens200Response listAPITokens()

List the current user\&#39;s token metadata

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { ListAPITokensRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  try {
    const data = await api.listAPITokens();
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

[**ListAPITokens200Response**](ListAPITokens200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Token metadata; token values are never listed |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listRivergateIdentities

> listRivergateIdentities()

List rivergate identities

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { ListRivergateIdentitiesRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  try {
    const data = await api.listRivergateIdentities();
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
| **200** | Identity metadata including human or machine kind, exact subject and system administrator status |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listWorkloadMappings

> listWorkloadMappings(cluster)

List exact workload identity mappings

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { ListWorkloadMappingsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // string
    cluster: cluster_example,
  } satisfies ListWorkloadMappingsRequest;

  try {
    const data = await api.listWorkloadMappings(body);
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
| **cluster** | `string` |  | [Defaults to `undefined`] |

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
| **200** | Mappings and machine principal IDs; system administrator only |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listWorkloadTrust

> listWorkloadTrust()

List configured workload issuer trust

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { ListWorkloadTrustRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  try {
    const data = await api.listWorkloadTrust();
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
| **200** | Explicit issuer, JWKS URL, audience and status; system administrator only |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## loginLocalAdministrator

> loginLocalAdministrator(loginLocalAdministratorRequest)

Sign in with the local bootstrap or explicitly activated recovery account

The initial password must be changed before privileged requests. After OIDC administrator handoff, login is available only during an operator activated recovery window.

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { LoginLocalAdministratorOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new AuthenticationApi();

  const body = {
    // LoginLocalAdministratorRequest
    loginLocalAdministratorRequest: ...,
  } satisfies LoginLocalAdministratorOperationRequest;

  try {
    const data = await api.loginLocalAdministrator(body);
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
| **loginLocalAdministratorRequest** | [LoginLocalAdministratorRequest](LoginLocalAdministratorRequest.md) |  | |

### Return type

`void` (Empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Browser session cookies set; includes password_change_required |  -  |
| **400** | Request is invalid |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## logoutBrowserSession

> logoutBrowserSession(xCSRFToken)

Logout browser session

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { LogoutBrowserSessionRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies LogoutBrowserSessionRequest;

  try {
    const data = await api.logoutBrowserSession(body);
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
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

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
| **204** | Session revoked |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## mapWorkloadIdentity

> mapWorkloadIdentity(cluster, mapWorkloadIdentityRequest, xCSRFToken)

Map an exact OIDC subject or Kubernetes ServiceAccount UID to a machine principal

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { MapWorkloadIdentityOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // string
    cluster: cluster_example,
    // MapWorkloadIdentityRequest
    mapWorkloadIdentityRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies MapWorkloadIdentityOperationRequest;

  try {
    const data = await api.mapWorkloadIdentity(body);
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
| **cluster** | `string` |  | [Defaults to `undefined`] |
| **mapWorkloadIdentityRequest** | [MapWorkloadIdentityRequest](MapWorkloadIdentityRequest.md) |  | |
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
| **201** | Mapping and non-human machine principal created; grant organization policy separately |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## revokeAPIToken

> revokeAPIToken(token, xCSRFToken)

Revoke API token

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { RevokeAPITokenRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // string | Token identifier, not the token value
    token: token_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RevokeAPITokenRequest;

  try {
    const data = await api.revokeAPIToken(body);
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
| **token** | `string` | Token identifier, not the token value | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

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
| **204** | Token revoked |  -  |
| **404** | Resource not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## setOIDCIdentityStatus

> setOIDCIdentityStatus(principal, setOIDCIdentityStatusRequest, xCSRFToken)

Set OIDC identity status

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { SetOIDCIdentityStatusOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new AuthenticationApi(config);

  const body = {
    // string
    principal: principal_example,
    // SetOIDCIdentityStatusRequest
    setOIDCIdentityStatusRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies SetOIDCIdentityStatusOperationRequest;

  try {
    const data = await api.setOIDCIdentityStatus(body);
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
| **principal** | `string` |  | [Defaults to `undefined`] |
| **setOIDCIdentityStatusRequest** | [SetOIDCIdentityStatusRequest](SetOIDCIdentityStatusRequest.md) |  | |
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
| **204** | Status updated; disabling revokes existing sessions and API tokens |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **409** | Identity is unavailable or is the last active OIDC system administrator |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## startOIDCLogin

> startOIDCLogin()

Start browser OIDC sign-in

### Example

```ts
import {
  Configuration,
  AuthenticationApi,
} from '@rivergate-dev/sdk';
import type { StartOIDCLoginRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new AuthenticationApi();

  try {
    const data = await api.startOIDCLogin();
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
| **302** | Redirect to configured OIDC provider |  -  |
| **400** | Sign-in host does not match the configured callback host |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


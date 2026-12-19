# FirstTimeSetupApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**activateInstallation**](FirstTimeSetupApi.md#activateinstallationoperation) | **POST** /api/v1/setup/complete | Confirm reviewed setup and activate Rivergate |
| [**configureInitialAccessPolicy**](FirstTimeSetupApi.md#configureinitialaccesspolicyoperation) | **POST** /api/v1/setup/access-policy | Configure account creation policy and enabled login methods |
| [**createInitialOrganization**](FirstTimeSetupApi.md#createinitialorganizationoperation) | **POST** /api/v1/setup/organization | Create the initial organization and owner binding |
| [**createInitialSuperAdministrator**](FirstTimeSetupApi.md#createinitialsuperadministratoroperation) | **POST** /api/v1/setup/admin | Create the initial instance-level Super Admin |
| [**createInstallationSetupSession**](FirstTimeSetupApi.md#createinstallationsetupsession) | **POST** /api/v1/setup/session | Claim the single expiring setup owner session |
| [**getInitialSetupReview**](FirstTimeSetupApi.md#getinitialsetupreview) | **GET** /api/v1/setup/review | Read a sanitized review of setup settings |
| [**getInstallationSetupStatus**](FirstTimeSetupApi.md#getinstallationsetupstatus) | **GET** /api/v1/setup/status | Read public installation and onboarding state |



## activateInstallation

> activateInstallation(activateInstallationRequest, xCSRFToken)

Confirm reviewed setup and activate Rivergate

### Example

```ts
import {
  Configuration,
  FirstTimeSetupApi,
} from '@rivergate-dev/sdk';
import type { ActivateInstallationOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new FirstTimeSetupApi();

  const body = {
    // ActivateInstallationRequest
    activateInstallationRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ActivateInstallationOperationRequest;

  try {
    const data = await api.activateInstallation(body);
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
| **activateInstallationRequest** | [ActivateInstallationRequest](ActivateInstallationRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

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
| **200** | Installation is active; initial setup mutations are permanently closed |  -  |
| **400** | Request is invalid |  -  |
| **409** | Mandatory setup steps are incomplete |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## configureInitialAccessPolicy

> configureInitialAccessPolicy(configureInitialAccessPolicyRequest, xCSRFToken)

Configure account creation policy and enabled login methods

### Example

```ts
import {
  Configuration,
  FirstTimeSetupApi,
} from '@rivergate-dev/sdk';
import type { ConfigureInitialAccessPolicyOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new FirstTimeSetupApi();

  const body = {
    // ConfigureInitialAccessPolicyRequest
    configureInitialAccessPolicyRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ConfigureInitialAccessPolicyOperationRequest;

  try {
    const data = await api.configureInitialAccessPolicy(body);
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
| **configureInitialAccessPolicyRequest** | [ConfigureInitialAccessPolicyRequest](ConfigureInitialAccessPolicyRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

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
| **200** | Access policy saved |  -  |
| **400** | Request is invalid |  -  |
| **409** | Invalid setup transition or provider is not configured |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createInitialOrganization

> createInitialOrganization(createInitialOrganizationRequest, xCSRFToken)

Create the initial organization and owner binding

### Example

```ts
import {
  Configuration,
  FirstTimeSetupApi,
} from '@rivergate-dev/sdk';
import type { CreateInitialOrganizationOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new FirstTimeSetupApi();

  const body = {
    // CreateInitialOrganizationRequest
    createInitialOrganizationRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateInitialOrganizationOperationRequest;

  try {
    const data = await api.createInitialOrganization(body);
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
| **createInitialOrganizationRequest** | [CreateInitialOrganizationRequest](CreateInitialOrganizationRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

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
| **201** | Initial organization created |  -  |
| **200** | Initial organization updated before activation |  -  |
| **400** | Request is invalid |  -  |
| **409** | Invalid setup transition or organization slug is unavailable |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createInitialSuperAdministrator

> createInitialSuperAdministrator(createInitialSuperAdministratorRequest, xCSRFToken)

Create the initial instance-level Super Admin

Requires the active setup cookie, CSRF verifier, an incomplete installation, and a server-side sequential state transition. Password hashes use Argon2id and are never returned.

### Example

```ts
import {
  Configuration,
  FirstTimeSetupApi,
} from '@rivergate-dev/sdk';
import type { CreateInitialSuperAdministratorOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new FirstTimeSetupApi();

  const body = {
    // CreateInitialSuperAdministratorRequest
    createInitialSuperAdministratorRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateInitialSuperAdministratorOperationRequest;

  try {
    const data = await api.createInitialSuperAdministrator(body);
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
| **createInitialSuperAdministratorRequest** | [CreateInitialSuperAdministratorRequest](CreateInitialSuperAdministratorRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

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
| **201** | Initial administrator created |  -  |
| **200** | Initial administrator updated before activation |  -  |
| **400** | Request is invalid |  -  |
| **409** | Invalid setup transition or administrator already exists |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createInstallationSetupSession

> createInstallationSetupSession()

Claim the single expiring setup owner session

Available only before activation. Sets an installation-scoped HttpOnly setup cookie and a separate CSRF verifier cookie.

### Example

```ts
import {
  Configuration,
  FirstTimeSetupApi,
} from '@rivergate-dev/sdk';
import type { CreateInstallationSetupSessionRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new FirstTimeSetupApi();

  try {
    const data = await api.createInstallationSetupSession();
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
| **204** | Setup session established |  -  |
| **409** | Setup is active, closed, or owned by another browser |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getInitialSetupReview

> getInitialSetupReview()

Read a sanitized review of setup settings

Requires the active setup session. Passwords, OAuth credentials, and key material are never included.

### Example

```ts
import {
  Configuration,
  FirstTimeSetupApi,
} from '@rivergate-dev/sdk';
import type { GetInitialSetupReviewRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new FirstTimeSetupApi();

  try {
    const data = await api.getInitialSetupReview();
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
| **200** | Sanitized administrator, organization, access, and provider status |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **409** | Setup review is not available at the current step |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getInstallationSetupStatus

> getInstallationSetupStatus()

Read public installation and onboarding state

Returns only sanitized lifecycle flags. PostgreSQL is authoritative; no setup credentials or provider secrets are returned.

### Example

```ts
import {
  Configuration,
  FirstTimeSetupApi,
} from '@rivergate-dev/sdk';
import type { GetInstallationSetupStatusRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new FirstTimeSetupApi();

  try {
    const data = await api.getInstallationSetupStatus();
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
| **200** | Current infrastructure and onboarding state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


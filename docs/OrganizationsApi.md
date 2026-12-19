# OrganizationsApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createOrganization**](OrganizationsApi.md#createorganizationoperation) | **POST** /api/v1/organizations | Create organization |
| [**getOrganization**](OrganizationsApi.md#getorganization) | **GET** /api/v1/organizations/{organization} | Get organization |
| [**getOrganizationKeyRotation**](OrganizationsApi.md#getorganizationkeyrotation) | **GET** /api/v1/organizations/{organization}/key-rotations/{job} | Read organization-key rotation status |
| [**grantMember**](OrganizationsApi.md#grantmemberoperation) | **POST** /api/v1/organizations/{organization}/members | Grant member |
| [**grantPolicyBinding**](OrganizationsApi.md#grantpolicybindingoperation) | **POST** /api/v1/organizations/{organization}/policies | Grant policy binding |
| [**listMembers**](OrganizationsApi.md#listmembers) | **GET** /api/v1/organizations/{organization}/members | List members |
| [**listOrganizationAuditEvents**](OrganizationsApi.md#listorganizationauditevents) | **GET** /api/v1/organizations/{organization}/audit | List security audit events for an organization |
| [**listOrganizationKeyMetadata**](OrganizationsApi.md#listorganizationkeymetadata) | **GET** /api/v1/organizations/{organization}/keys | List non-secret key metadata for an organization |
| [**listOrganizations**](OrganizationsApi.md#listorganizations) | **GET** /api/v1/organizations | List organizations |
| [**listPolicyBindings**](OrganizationsApi.md#listpolicybindings) | **GET** /api/v1/organizations/{organization}/policies | List policy bindings |
| [**revokeMember**](OrganizationsApi.md#revokemember) | **DELETE** /api/v1/organizations/{organization}/members/{principal} | Revoke member |
| [**revokePolicyBinding**](OrganizationsApi.md#revokepolicybinding) | **DELETE** /api/v1/organizations/{organization}/policies/{binding} | Revoke policy binding |
| [**startOrganizationKeyRotation**](OrganizationsApi.md#startorganizationkeyrotation) | **POST** /api/v1/organizations/{organization}/key-rotations | Start or resume organization KEK rewrapping |
| [**updateOrganization**](OrganizationsApi.md#updateorganizationoperation) | **PUT** /api/v1/organizations/{organization} | Update organization |



## createOrganization

> { [key: string]: any; } createOrganization(createOrganizationRequest, xCSRFToken)

Create organization

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { CreateOrganizationOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // CreateOrganizationRequest
    createOrganizationRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateOrganizationOperationRequest;

  try {
    const data = await api.createOrganization(body);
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
| **createOrganizationRequest** | [CreateOrganizationRequest](CreateOrganizationRequest.md) |  | |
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


## getOrganization

> { [key: string]: any; } getOrganization(organization)

Get organization

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { GetOrganizationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
  } satisfies GetOrganizationRequest;

  try {
    const data = await api.getOrganization(body);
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


## getOrganizationKeyRotation

> HierarchyRotationJob getOrganizationKeyRotation(organization, job)

Read organization-key rotation status

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { GetOrganizationKeyRotationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    job: job_example,
  } satisfies GetOrganizationKeyRotationRequest;

  try {
    const data = await api.getOrganizationKeyRotation(body);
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
| **job** | `string` |  | [Defaults to `undefined`] |

### Return type

[**HierarchyRotationJob**](HierarchyRotationJob.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Current rotation progress |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## grantMember

> grantMember(organization, grantMemberRequest, xCSRFToken)

Grant member

The machine role is membership-only and grants no actions. Machine identities must use this role and receive separate narrow scoped policies. Human identities cannot use the machine role.

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { GrantMemberOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
    // GrantMemberRequest
    grantMemberRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies GrantMemberOperationRequest;

  try {
    const data = await api.grantMember(body);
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
| **grantMemberRequest** | [GrantMemberRequest](GrantMemberRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

`void` (Empty response body)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Membership granted |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## grantPolicyBinding

> { [key: string]: any; } grantPolicyBinding(organization, grantPolicyBindingRequest, xCSRFToken)

Grant policy binding

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { GrantPolicyBindingOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
    // GrantPolicyBindingRequest
    grantPolicyBindingRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies GrantPolicyBindingOperationRequest;

  try {
    const data = await api.grantPolicyBinding(body);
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
| **grantPolicyBindingRequest** | [GrantPolicyBindingRequest](GrantPolicyBindingRequest.md) |  | |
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


## listMembers

> InlineObject listMembers(organization)

List members

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { ListMembersRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
  } satisfies ListMembersRequest;

  try {
    const data = await api.listMembers(body);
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


## listOrganizationAuditEvents

> ListOrganizationAuditEvents200Response listOrganizationAuditEvents(organization, before, limit)

List security audit events for an organization

Requires organization audit-read permission. Each successful read is itself recorded in the system audit chain. No secret values are included.

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { ListOrganizationAuditEventsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
    // number | Return events with a lower sequence number than this cursor. (optional)
    before: 56,
    // number (optional)
    limit: 56,
  } satisfies ListOrganizationAuditEventsRequest;

  try {
    const data = await api.listOrganizationAuditEvents(body);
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
| **before** | `number` | Return events with a lower sequence number than this cursor. | [Optional] [Defaults to `undefined`] |
| **limit** | `number` |  | [Optional] [Defaults to `50`] |

### Return type

[**ListOrganizationAuditEvents200Response**](ListOrganizationAuditEvents200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Audit events ordered newest first |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listOrganizationKeyMetadata

> ListOrganizationKeyMetadata200Response listOrganizationKeyMetadata(organization)

List non-secret key metadata for an organization

Requires organization key-management permission. Wrapped key bytes and plaintext key material are never returned.

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { ListOrganizationKeyMetadataRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
  } satisfies ListOrganizationKeyMetadataRequest;

  try {
    const data = await api.listOrganizationKeyMetadata(body);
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

[**ListOrganizationKeyMetadata200Response**](ListOrganizationKeyMetadata200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Organization and project key metadata |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listOrganizations

> InlineObject listOrganizations()

List organizations

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { ListOrganizationsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  try {
    const data = await api.listOrganizations();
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
| **401** | Missing, expired, revoked, or invalid credentials |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listPolicyBindings

> InlineObject listPolicyBindings(organization, scopeType, scopeId)

List policy bindings

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { ListPolicyBindingsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string (optional)
    scopeType: scopeType_example,
    // string (optional)
    scopeId: scopeId_example,
  } satisfies ListPolicyBindingsRequest;

  try {
    const data = await api.listPolicyBindings(body);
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
| **scopeType** | `string` |  | [Optional] [Defaults to `undefined`] |
| **scopeId** | `string` |  | [Optional] [Defaults to `undefined`] |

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


## revokeMember

> revokeMember(organization, principal, xCSRFToken)

Revoke member

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { RevokeMemberRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    principal: principal_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RevokeMemberRequest;

  try {
    const data = await api.revokeMember(body);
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
| **principal** | `string` |  | [Defaults to `undefined`] |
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
| **204** | Membership suspended |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## revokePolicyBinding

> revokePolicyBinding(organization, binding, xCSRFToken)

Revoke policy binding

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { RevokePolicyBindingRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    binding: binding_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RevokePolicyBindingRequest;

  try {
    const data = await api.revokePolicyBinding(body);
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
| **binding** | `string` |  | [Defaults to `undefined`] |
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
| **204** | Policy binding revoked |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## startOrganizationKeyRotation

> HierarchyRotationJob startOrganizationKeyRotation(organization, xCSRFToken)

Start or resume organization KEK rewrapping

Requires organization key-management permission. Activates a new organization KEK and asynchronously rewraps retained project keys and provider configuration keys. Secret ciphertext and plaintext are unchanged; previous KEKs remain retained.

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { StartOrganizationKeyRotationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies StartOrganizationKeyRotationRequest;

  try {
    const data = await api.startOrganizationKeyRotation(body);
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
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HierarchyRotationJob**](HierarchyRotationJob.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Rotation job accepted |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## updateOrganization

> { [key: string]: any; } updateOrganization(organization, updateOrganizationRequest, xCSRFToken)

Update organization

### Example

```ts
import {
  Configuration,
  OrganizationsApi,
} from '@rivergate-dev/sdk';
import type { UpdateOrganizationOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new OrganizationsApi(config);

  const body = {
    // string
    organization: organization_example,
    // UpdateOrganizationRequest
    updateOrganizationRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies UpdateOrganizationOperationRequest;

  try {
    const data = await api.updateOrganization(body);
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
| **updateOrganizationRequest** | [UpdateOrganizationRequest](UpdateOrganizationRequest.md) |  | |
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


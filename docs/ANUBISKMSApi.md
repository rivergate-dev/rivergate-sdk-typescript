# ANUBISKMSApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**confirmKMSKeyDestruction**](ANUBISKMSApi.md#confirmkmskeydestruction) | **POST** /api/v1/organizations/{organization}/projects/{project}/kms/keys/{key}/destroy | Confirm delayed key destruction |
| [**createKMSKey**](ANUBISKMSApi.md#createkmskeyoperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/kms/keys | Create a customer managed AES-256-GCM key |
| [**decryptWithKMSKey**](ANUBISKMSApi.md#decryptwithkmskeyoperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/kms/keys/{key}/decrypt | Decrypt data using a retained or active key version |
| [**destroyKMSKey**](ANUBISKMSApi.md#destroykmskey) | **DELETE** /api/v1/organizations/{organization}/projects/{project}/kms/keys/{key} | Request delayed destruction of a disabled KMS key |
| [**encryptWithKMSKey**](ANUBISKMSApi.md#encryptwithkmskey) | **POST** /api/v1/organizations/{organization}/projects/{project}/kms/keys/{key}/encrypt | Encrypt data using the active KMS key version |
| [**generateKMSDataKey**](ANUBISKMSApi.md#generatekmsdatakey) | **POST** /api/v1/organizations/{organization}/projects/{project}/kms/keys/{key}/data-keys | Generate a DEK and return plaintext and wrapped copies |
| [**listKMSKeys**](ANUBISKMSApi.md#listkmskeys) | **GET** /api/v1/organizations/{organization}/projects/{project}/kms/keys | List project KMS key metadata |
| [**rotateKMSKey**](ANUBISKMSApi.md#rotatekmskey) | **POST** /api/v1/organizations/{organization}/projects/{project}/kms/keys/{key}/rotate | Create and activate a new key version |
| [**setKMSKeyStatus**](ANUBISKMSApi.md#setkmskeystatus) | **PUT** /api/v1/organizations/{organization}/projects/{project}/kms/keys/{key} | Enable or disable a KMS key |
| [**unwrapKMSDataKey**](ANUBISKMSApi.md#unwrapkmsdatakeyoperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/kms/keys/{key}/data-keys/decrypt | Unwrap a previously generated DEK |



## confirmKMSKeyDestruction

> KMSKey confirmKMSKeyDestruction(organization, project, key, xCSRFToken)

Confirm delayed key destruction

Requires a different key manager from the requester and a completed 24-hour delay. Wrapped key material is then irreversibly cleared.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { ConfirmKMSKeyDestructionRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    key: key_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ConfirmKMSKeyDestructionRequest;

  try {
    const data = await api.confirmKMSKeyDestruction(body);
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
| **key** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**KMSKey**](KMSKey.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Destroyed key tombstone |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createKMSKey

> KMSKey createKMSKey(organization, project, createKMSKeyRequest, xCSRFToken)

Create a customer managed AES-256-GCM key

Requires project key-management permission. The generated key is wrapped by the project\&#39;s active key before PostgreSQL storage.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { CreateKMSKeyOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // CreateKMSKeyRequest
    createKMSKeyRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateKMSKeyOperationRequest;

  try {
    const data = await api.createKMSKey(body);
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
| **createKMSKeyRequest** | [CreateKMSKeyRequest](CreateKMSKeyRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**KMSKey**](KMSKey.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Key created |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## decryptWithKMSKey

> DecryptWithKMSKey200Response decryptWithKMSKey(organization, project, key, decryptWithKMSKeyRequest, xCSRFToken)

Decrypt data using a retained or active key version

Requires project key-use permission. Plaintext is returned only after the durable audit event commits.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { DecryptWithKMSKeyOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    key: key_example,
    // DecryptWithKMSKeyRequest
    decryptWithKMSKeyRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies DecryptWithKMSKeyOperationRequest;

  try {
    const data = await api.decryptWithKMSKey(body);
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
| **key** | `string` |  | [Defaults to `undefined`] |
| **decryptWithKMSKeyRequest** | [DecryptWithKMSKeyRequest](DecryptWithKMSKeyRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**DecryptWithKMSKey200Response**](DecryptWithKMSKey200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Plaintext as base64 bytes |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## destroyKMSKey

> KMSDestructionRequest destroyKMSKey(organization, project, key, xCSRFToken)

Request delayed destruction of a disabled KMS key

Starts a 24-hour destruction delay. A different project key manager must confirm after the delay. Re-enabling the key cancels the request. Requires project key-management permission.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { DestroyKMSKeyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    key: key_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies DestroyKMSKeyRequest;

  try {
    const data = await api.destroyKMSKey(body);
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
| **key** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**KMSDestructionRequest**](KMSDestructionRequest.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Delayed destruction requested |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## encryptWithKMSKey

> KMSEnvelope encryptWithKMSKey(organization, project, key, kMSEncryptRequest, xCSRFToken)

Encrypt data using the active KMS key version

Requires project key-use permission. Plaintext is accepted only in the request body; returned envelope includes the authenticated encryption context.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { EncryptWithKMSKeyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    key: key_example,
    // KMSEncryptRequest
    kMSEncryptRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies EncryptWithKMSKeyRequest;

  try {
    const data = await api.encryptWithKMSKey(body);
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
| **key** | `string` |  | [Defaults to `undefined`] |
| **kMSEncryptRequest** | [KMSEncryptRequest](KMSEncryptRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**KMSEnvelope**](KMSEnvelope.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Authenticated ciphertext |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## generateKMSDataKey

> KMSDataKey generateKMSDataKey(organization, project, key, xCSRFToken)

Generate a DEK and return plaintext and wrapped copies

Requires project key-use permission. The plaintext key is returned once; Rivergate does not persist it.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { GenerateKMSDataKeyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    key: key_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies GenerateKMSDataKeyRequest;

  try {
    const data = await api.generateKMSDataKey(body);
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
| **key** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**KMSDataKey**](KMSDataKey.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Generated data key |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listKMSKeys

> InlineObject listKMSKeys(organization, project)

List project KMS key metadata

Requires project metadata access. Key material and wrapped key bytes are never returned.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { ListKMSKeysRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies ListKMSKeysRequest;

  try {
    const data = await api.listKMSKeys(body);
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
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## rotateKMSKey

> KMSKey rotateKMSKey(organization, project, key, xCSRFToken)

Create and activate a new key version

The previous version remains available for decrypting existing ciphertext. Requires project key-management permission.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { RotateKMSKeyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    key: key_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RotateKMSKeyRequest;

  try {
    const data = await api.rotateKMSKey(body);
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
| **key** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**KMSKey**](KMSKey.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | New active version |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## setKMSKeyStatus

> KMSKey setKMSKeyStatus(organization, project, key, kMSKeyStatusRequest, xCSRFToken)

Enable or disable a KMS key

Disabling prevents new encryption and decryption operations. Requires project key-management permission.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { SetKMSKeyStatusRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    key: key_example,
    // KMSKeyStatusRequest
    kMSKeyStatusRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies SetKMSKeyStatusRequest;

  try {
    const data = await api.setKMSKeyStatus(body);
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
| **key** | `string` |  | [Defaults to `undefined`] |
| **kMSKeyStatusRequest** | [KMSKeyStatusRequest](KMSKeyStatusRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**KMSKey**](KMSKey.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Updated metadata |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## unwrapKMSDataKey

> UnwrapKMSDataKey200Response unwrapKMSDataKey(organization, project, key, unwrapKMSDataKeyRequest, xCSRFToken)

Unwrap a previously generated DEK

Requires project key-use permission and returns plaintext only after the durable audit event commits.

### Example

```ts
import {
  Configuration,
  ANUBISKMSApi,
} from '@rivergate-dev/sdk';
import type { UnwrapKMSDataKeyOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new ANUBISKMSApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    key: key_example,
    // UnwrapKMSDataKeyRequest
    unwrapKMSDataKeyRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies UnwrapKMSDataKeyOperationRequest;

  try {
    const data = await api.unwrapKMSDataKey(body);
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
| **key** | `string` |  | [Defaults to `undefined`] |
| **unwrapKMSDataKeyRequest** | [UnwrapKMSDataKeyRequest](UnwrapKMSDataKeyRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**UnwrapKMSDataKey200Response**](UnwrapKMSDataKey200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Plaintext DEK as base64 bytes |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


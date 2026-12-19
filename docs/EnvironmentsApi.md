# EnvironmentsApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createEnvironment**](EnvironmentsApi.md#createenvironment) | **POST** /api/v1/organizations/{organization}/projects/{project}/environments | Create environment |
| [**deleteEnvironment**](EnvironmentsApi.md#deleteenvironment) | **DELETE** /api/v1/organizations/{organization}/projects/{project}/environments/{environment} | Delete environment |
| [**getEnvironment**](EnvironmentsApi.md#getenvironment) | **GET** /api/v1/organizations/{organization}/projects/{project}/environments/{environment} | Get environment |
| [**listEnvironments**](EnvironmentsApi.md#listenvironments) | **GET** /api/v1/organizations/{organization}/projects/{project}/environments | List environments |
| [**updateEnvironment**](EnvironmentsApi.md#updateenvironment) | **PUT** /api/v1/organizations/{organization}/projects/{project}/environments/{environment} | Update environment |



## createEnvironment

> { [key: string]: any; } createEnvironment(organization, project, requestBody, xCSRFToken)

Create environment

### Example

```ts
import {
  Configuration,
  EnvironmentsApi,
} from '@rivergate-dev/sdk';
import type { CreateEnvironmentRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new EnvironmentsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // { [key: string]: any; }
    requestBody: Object,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateEnvironmentRequest;

  try {
    const data = await api.createEnvironment(body);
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
| **requestBody** | `{ [key: string]: any; }` |  | |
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


## deleteEnvironment

> deleteEnvironment(organization, project, environment, xCSRFToken)

Delete environment

### Example

```ts
import {
  Configuration,
  EnvironmentsApi,
} from '@rivergate-dev/sdk';
import type { DeleteEnvironmentRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new EnvironmentsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies DeleteEnvironmentRequest;

  try {
    const data = await api.deleteEnvironment(body);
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
| **204** | Environment soft-deleted |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getEnvironment

> { [key: string]: any; } getEnvironment(organization, project, environment)

Get environment

### Example

```ts
import {
  Configuration,
  EnvironmentsApi,
} from '@rivergate-dev/sdk';
import type { GetEnvironmentRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new EnvironmentsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
  } satisfies GetEnvironmentRequest;

  try {
    const data = await api.getEnvironment(body);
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


## listEnvironments

> InlineObject listEnvironments(organization, project)

List environments

### Example

```ts
import {
  Configuration,
  EnvironmentsApi,
} from '@rivergate-dev/sdk';
import type { ListEnvironmentsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new EnvironmentsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies ListEnvironmentsRequest;

  try {
    const data = await api.listEnvironments(body);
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

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## updateEnvironment

> { [key: string]: any; } updateEnvironment(organization, project, environment, requestBody, xCSRFToken)

Update environment

### Example

```ts
import {
  Configuration,
  EnvironmentsApi,
} from '@rivergate-dev/sdk';
import type { UpdateEnvironmentRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new EnvironmentsApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    environment: environment_example,
    // { [key: string]: any; }
    requestBody: Object,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies UpdateEnvironmentRequest;

  try {
    const data = await api.updateEnvironment(body);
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
| **requestBody** | `{ [key: string]: any; }` |  | |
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


# PlatformRecoveryApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createPlatformBackup**](PlatformRecoveryApi.md#createplatformbackup) | **POST** /api/v1/system/recovery/backups | Queue an encrypted PostgreSQL and configuration backup |
| [**getPlatformRecoveryStatus**](PlatformRecoveryApi.md#getplatformrecoverystatus) | **GET** /api/v1/system/recovery/ | Read encrypted platform backup and recovery status |
| [**listPlatformBackups**](PlatformRecoveryApi.md#listplatformbackups) | **GET** /api/v1/system/recovery/backups | List encrypted recovery points |
| [**listPlatformRecoveryJobs**](PlatformRecoveryApi.md#listplatformrecoveryjobs) | **GET** /api/v1/system/recovery/jobs | List backup, verification and restore-test jobs |
| [**runPlatformRestoreExercise**](PlatformRecoveryApi.md#runplatformrestoreexercise) | **POST** /api/v1/system/recovery/backups/{backup}/restore-tests | Restore into the configured empty isolated recovery database and verify it |
| [**verifyPlatformBackup**](PlatformRecoveryApi.md#verifyplatformbackup) | **POST** /api/v1/system/recovery/backups/{backup}/verify | Queue manifest, encryption and PostgreSQL archive verification |



## createPlatformBackup

> { [key: string]: any; } createPlatformBackup(xCSRFToken)

Queue an encrypted PostgreSQL and configuration backup

### Example

```ts
import {
  Configuration,
  PlatformRecoveryApi,
} from '@rivergate-dev/sdk';
import type { CreatePlatformBackupRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new PlatformRecoveryApi(config);

  const body = {
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreatePlatformBackupRequest;

  try {
    const data = await api.createPlatformBackup(body);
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

**{ [key: string]: any; }**

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Resource created |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getPlatformRecoveryStatus

> PlatformRecoveryStatus getPlatformRecoveryStatus()

Read encrypted platform backup and recovery status

System-admin only. Reports key references and fingerprints, never key bytes.

### Example

```ts
import {
  Configuration,
  PlatformRecoveryApi,
} from '@rivergate-dev/sdk';
import type { GetPlatformRecoveryStatusRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new PlatformRecoveryApi(config);

  try {
    const data = await api.getPlatformRecoveryStatus();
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

[**PlatformRecoveryStatus**](PlatformRecoveryStatus.md)

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Recovery configuration and status |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listPlatformBackups

> ListPlatformBackups200Response listPlatformBackups()

List encrypted recovery points

### Example

```ts
import {
  Configuration,
  PlatformRecoveryApi,
} from '@rivergate-dev/sdk';
import type { ListPlatformBackupsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new PlatformRecoveryApi(config);

  try {
    const data = await api.listPlatformBackups();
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

[**ListPlatformBackups200Response**](ListPlatformBackups200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Recovery catalog |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listPlatformRecoveryJobs

> listPlatformRecoveryJobs()

List backup, verification and restore-test jobs

### Example

```ts
import {
  Configuration,
  PlatformRecoveryApi,
} from '@rivergate-dev/sdk';
import type { ListPlatformRecoveryJobsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new PlatformRecoveryApi(config);

  try {
    const data = await api.listPlatformRecoveryJobs();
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
| **200** | Recent recovery jobs |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## runPlatformRestoreExercise

> { [key: string]: any; } runPlatformRestoreExercise(backup, xCSRFToken)

Restore into the configured empty isolated recovery database and verify it

### Example

```ts
import {
  Configuration,
  PlatformRecoveryApi,
} from '@rivergate-dev/sdk';
import type { RunPlatformRestoreExerciseRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new PlatformRecoveryApi(config);

  const body = {
    // string
    backup: backup_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RunPlatformRestoreExerciseRequest;

  try {
    const data = await api.runPlatformRestoreExercise(body);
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
| **backup** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

**{ [key: string]: any; }**

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Resource created |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## verifyPlatformBackup

> { [key: string]: any; } verifyPlatformBackup(backup, xCSRFToken)

Queue manifest, encryption and PostgreSQL archive verification

### Example

```ts
import {
  Configuration,
  PlatformRecoveryApi,
} from '@rivergate-dev/sdk';
import type { VerifyPlatformBackupRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
  });
  const api = new PlatformRecoveryApi(config);

  const body = {
    // string
    backup: backup_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies VerifyPlatformBackupRequest;

  try {
    const data = await api.verifyPlatformBackup(body);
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
| **backup** | `string` |  | [Defaults to `undefined`] |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

**{ [key: string]: any; }**

### Authorization

[BrowserSession](../README.md#BrowserSession)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Resource created |  -  |
| **401** | Missing, expired, revoked, or invalid credentials |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


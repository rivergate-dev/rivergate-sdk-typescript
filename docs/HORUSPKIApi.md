# HORUSPKIApi

All URIs are relative to *https://localhost:8080*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**bulkIssueCertificates**](HORUSPKIApi.md#bulkissuecertificates) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/certificates/bulk | Bulk issue certificates |
| [**bulkRenewCertificates**](HORUSPKIApi.md#bulkrenewcertificates) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificates/bulk-renew | Bulk renew certificates |
| [**checkCertificateOCSPStatus**](HORUSPKIApi.md#checkcertificateocspstatus) | **POST** /api/v1/public/certificate-authorities/{ca}/ocsp | Check certificate OCSP status |
| [**configureDNSProvider**](HORUSPKIApi.md#configurednsprovider) | **POST** /api/v1/organizations/{organization}/projects/{project}/dns-providers/{providerType} | Configure DNS provider |
| [**configureExternalCAESTEnrollment**](HORUSPKIApi.md#configureexternalcaestenrollment) | **PUT** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/est | Configure external caest enrollment |
| [**createACMEAccount**](HORUSPKIApi.md#createacmeaccount) | **POST** /api/v1/organizations/{organization}/projects/{project}/acme/accounts | Create ACME account |
| [**createCertificateDiscoveryTarget**](HORUSPKIApi.md#createcertificatediscoverytargetoperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-discovery/targets | Create certificate discovery target |
| [**createIntermediateCertificateAuthority**](HORUSPKIApi.md#createintermediatecertificateauthority) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/intermediates | Create intermediate certificate authority |
| [**createOfflineIntermediateRequest**](HORUSPKIApi.md#createofflineintermediaterequest) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/intermediate-requests | Create offline intermediate request |
| [**createRootCertificateAuthority**](HORUSPKIApi.md#createrootcertificateauthority) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities | Create root certificate authority |
| [**deleteCertificateDiscoveryTarget**](HORUSPKIApi.md#deletecertificatediscoverytarget) | **DELETE** /api/v1/organizations/{organization}/projects/{project}/certificate-discovery/targets/{target} | Delete certificate discovery target |
| [**destroyCertificateAuthorityKey**](HORUSPKIApi.md#destroycertificateauthoritykey) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/destroy | Destroy certificate authority key |
| [**getACMEHTTP01Challenge**](HORUSPKIApi.md#getacmehttp01challenge) | **GET** /.well-known/acme-challenge/{token} | Get acmehttp 01 challenge |
| [**getCertificate**](HORUSPKIApi.md#getcertificate) | **GET** /api/v1/organizations/{organization}/projects/{project}/certificates/{certificate} | Get certificate |
| [**getCertificateRevocationList**](HORUSPKIApi.md#getcertificaterevocationlist) | **GET** /api/v1/public/certificate-authorities/{ca}/crl | Get certificate revocation list |
| [**getPublicCACertificate**](HORUSPKIApi.md#getpubliccacertificate) | **GET** /api/v1/public/certificate-authorities/{ca}/certificate | Get public CA certificate |
| [**importExternalCertificateAuthority**](HORUSPKIApi.md#importexternalcertificateauthority) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/external | Import external certificate authority |
| [**importOfflineIntermediateCertificate**](HORUSPKIApi.md#importofflineintermediatecertificateoperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/ca-signing-requests/{request}/import | Import offline intermediate certificate |
| [**issueACMECertificate**](HORUSPKIApi.md#issueacmecertificate) | **POST** /api/v1/organizations/{organization}/projects/{project}/acme/accounts/{account}/dns-providers/{provider}/certificates | Issue ACME certificate |
| [**issueACMECertificateHTTP01OrTLSALPN01**](HORUSPKIApi.md#issueacmecertificatehttp01ortlsalpn01) | **POST** /api/v1/organizations/{organization}/projects/{project}/acme/accounts/{account}/certificates | Issue ACME certificate HTTP 01 or tlsalpn 01 |
| [**issueCertificate**](HORUSPKIApi.md#issuecertificate) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/certificates | Issue certificate |
| [**listACMEAccounts**](HORUSPKIApi.md#listacmeaccounts) | **GET** /api/v1/organizations/{organization}/projects/{project}/acme/accounts | List ACME accounts |
| [**listCertificateAuthorities**](HORUSPKIApi.md#listcertificateauthorities) | **GET** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities | List certificate authorities |
| [**listCertificateDiscoveryTargets**](HORUSPKIApi.md#listcertificatediscoverytargets) | **GET** /api/v1/organizations/{organization}/projects/{project}/certificate-discovery/targets | List certificate discovery targets |
| [**listCertificates**](HORUSPKIApi.md#listcertificates) | **GET** /api/v1/organizations/{organization}/projects/{project}/certificates | List certificates |
| [**listDNSProviders**](HORUSPKIApi.md#listdnsproviders) | **GET** /api/v1/organizations/{organization}/projects/{project}/dns-providers | List DNS providers |
| [**listPendingCARequests**](HORUSPKIApi.md#listpendingcarequests) | **GET** /api/v1/organizations/{organization}/projects/{project}/ca-signing-requests | List pending CA requests |
| [**recoverCompromisedCA**](HORUSPKIApi.md#recovercompromisedca) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/compromise | Recover compromised CA |
| [**renewACMECertificate**](HORUSPKIApi.md#renewacmecertificate) | **POST** /api/v1/organizations/{organization}/projects/{project}/acme/accounts/{account}/dns-providers/{provider}/certificates/{certificate}/renew | Renew ACME certificate |
| [**renewACMECertificateHTTP01OrTLSALPN01**](HORUSPKIApi.md#renewacmecertificatehttp01ortlsalpn01) | **POST** /api/v1/organizations/{organization}/projects/{project}/acme/accounts/{account}/certificates/{certificate}/renew | Renew ACME certificate HTTP 01 or tlsalpn 01 |
| [**renewCertificate**](HORUSPKIApi.md#renewcertificate) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificates/{certificate}/renew | Renew certificate |
| [**revokeCertificate**](HORUSPKIApi.md#revokecertificateoperation) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificates/{certificate}/revoke | Revoke certificate |
| [**rolloverACMEAccountKey**](HORUSPKIApi.md#rolloveracmeaccountkey) | **POST** /api/v1/organizations/{organization}/projects/{project}/acme/accounts/{account}/key-rollover | Rollover ACME account key |
| [**rolloverIntermediateCA**](HORUSPKIApi.md#rolloverintermediateca) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/rollover | Rollover intermediate CA |
| [**rolloverRootCA**](HORUSPKIApi.md#rolloverrootca) | **POST** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/rollover-root | Rollover root CA |
| [**setCertificateAuthorityStatus**](HORUSPKIApi.md#setcertificateauthoritystatusoperation) | **PUT** /api/v1/organizations/{organization}/projects/{project}/certificate-authorities/{ca}/status | Set certificate authority status |



## bulkIssueCertificates

> HORUSBulkCertificateResultSet bulkIssueCertificates(organization, project, ca, hORUSBulkIssueInput, xCSRFToken)

Bulk issue certificates

Issues up to 20 CSRs independently and returns one result for each request. The operation is partially successful when some CSR or policy checks fail.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { BulkIssueCertificatesRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // HORUSBulkIssueInput
    hORUSBulkIssueInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies BulkIssueCertificatesRequest;

  try {
    const data = await api.bulkIssueCertificates(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
| **hORUSBulkIssueInput** | [HORUSBulkIssueInput](HORUSBulkIssueInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSBulkCertificateResultSet**](HORUSBulkCertificateResultSet.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Per-request issuance results |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## bulkRenewCertificates

> HORUSBulkCertificateResultSet bulkRenewCertificates(organization, project, hORUSBulkRenewInput, xCSRFToken)

Bulk renew certificates

Renews up to 20 certificates independently using replacement CSRs supplied by their key holders.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { BulkRenewCertificatesRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // HORUSBulkRenewInput
    hORUSBulkRenewInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies BulkRenewCertificatesRequest;

  try {
    const data = await api.bulkRenewCertificates(body);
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
| **hORUSBulkRenewInput** | [HORUSBulkRenewInput](HORUSBulkRenewInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSBulkCertificateResultSet**](HORUSBulkCertificateResultSet.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Per-request renewal results |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## checkCertificateOCSPStatus

> Blob checkCertificateOCSPStatus(ca, body)

Check certificate OCSP status

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { CheckCertificateOCSPStatusRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new HORUSPKIApi();

  const body = {
    // string
    ca: ca_example,
    // Blob
    body: BINARY_DATA_HERE,
  } satisfies CheckCertificateOCSPStatusRequest;

  try {
    const data = await api.checkCertificateOCSPStatus(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
| **body** | `Blob` |  | |

### Return type

**Blob**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: `application/ocsp-request`
- **Accept**: `application/ocsp-response`, `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | DER encoded OCSP response |  -  |
| **400** | Request is invalid |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## configureDNSProvider

> HORUSDNSProvider configureDNSProvider(providerType, organization, project, hORUSDNSProviderInput, xCSRFToken)

Configure DNS provider

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ConfigureDNSProviderRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // 'cloudflare' | 'route53' | 'gcloud' | 'azuredns'
    providerType: providerType_example,
    // string
    organization: organization_example,
    // string
    project: project_example,
    // HORUSDNSProviderInput
    hORUSDNSProviderInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ConfigureDNSProviderRequest;

  try {
    const data = await api.configureDNSProvider(body);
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
| **providerType** | `cloudflare`, `route53`, `gcloud`, `azuredns` |  | [Defaults to `undefined`] [Enum: cloudflare, route53, gcloud, azuredns] |
| **organization** | `string` |  | [Defaults to `undefined`] |
| **project** | `string` |  | [Defaults to `undefined`] |
| **hORUSDNSProviderInput** | [HORUSDNSProviderInput](HORUSDNSProviderInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSDNSProvider**](HORUSDNSProvider.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | DNS provider configured using a reference to an ANUBIS secret |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## configureExternalCAESTEnrollment

> configureExternalCAESTEnrollment(organization, project, ca, hORUSESTEnrollmentInput, xCSRFToken)

Configure external caest enrollment

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ConfigureExternalCAESTEnrollmentRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // HORUSESTEnrollmentInput
    hORUSESTEnrollmentInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ConfigureExternalCAESTEnrollmentRequest;

  try {
    const data = await api.configureExternalCAESTEnrollment(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
| **hORUSESTEnrollmentInput** | [HORUSESTEnrollmentInput](HORUSESTEnrollmentInput.md) |  | |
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
| **204** | EST enrollment endpoint configured; Basic Auth secret remains in ANUBIS |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createACMEAccount

> HORUSACMEAccount createACMEAccount(organization, project, hORUSACMEAccountInput, xCSRFToken)

Create ACME account

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { CreateACMEAccountRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // HORUSACMEAccountInput
    hORUSACMEAccountInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateACMEAccountRequest;

  try {
    const data = await api.createACMEAccount(body);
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
| **hORUSACMEAccountInput** | [HORUSACMEAccountInput](HORUSACMEAccountInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSACMEAccount**](HORUSACMEAccount.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | ACME account registered with an ANUBIS protected account key |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createCertificateDiscoveryTarget

> HORUSCertificateDiscoveryTarget createCertificateDiscoveryTarget(organization, project, createCertificateDiscoveryTargetRequest, xCSRFToken)

Create certificate discovery target

Registers an exact host and port for scheduled TLS certificate inspection. The scanner performs a TLS handshake only and sends no application data.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { CreateCertificateDiscoveryTargetOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // CreateCertificateDiscoveryTargetRequest
    createCertificateDiscoveryTargetRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateCertificateDiscoveryTargetOperationRequest;

  try {
    const data = await api.createCertificateDiscoveryTarget(body);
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
| **createCertificateDiscoveryTargetRequest** | [CreateCertificateDiscoveryTargetRequest](CreateCertificateDiscoveryTargetRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificateDiscoveryTarget**](HORUSCertificateDiscoveryTarget.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | TLS discovery target registered |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createIntermediateCertificateAuthority

> HORUSCertificateAuthority createIntermediateCertificateAuthority(organization, project, ca, hORUSCAInput, xCSRFToken)

Create intermediate certificate authority

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { CreateIntermediateCertificateAuthorityRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // HORUSCAInput
    hORUSCAInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateIntermediateCertificateAuthorityRequest;

  try {
    const data = await api.createIntermediateCertificateAuthority(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
| **hORUSCAInput** | [HORUSCAInput](HORUSCAInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificateAuthority**](HORUSCertificateAuthority.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Created subordinate CA; key reference is not returned |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createOfflineIntermediateRequest

> HORUSCASigningRequest createOfflineIntermediateRequest(organization, project, ca, hORUSCAInput, xCSRFToken)

Create offline intermediate request

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { CreateOfflineIntermediateRequestRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // HORUSCAInput
    hORUSCAInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateOfflineIntermediateRequestRequest;

  try {
    const data = await api.createOfflineIntermediateRequest(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
| **hORUSCAInput** | [HORUSCAInput](HORUSCAInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCASigningRequest**](HORUSCASigningRequest.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Created protected intermediate key and CSR for offline parent signing |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createRootCertificateAuthority

> HORUSCertificateAuthority createRootCertificateAuthority(organization, project, hORUSCAInput, xCSRFToken)

Create root certificate authority

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { CreateRootCertificateAuthorityRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // HORUSCAInput
    hORUSCAInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies CreateRootCertificateAuthorityRequest;

  try {
    const data = await api.createRootCertificateAuthority(body);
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
| **hORUSCAInput** | [HORUSCAInput](HORUSCAInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificateAuthority**](HORUSCertificateAuthority.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Created root CA with public certificate and opaque key reference omitted |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## deleteCertificateDiscoveryTarget

> deleteCertificateDiscoveryTarget(organization, project, target, xCSRFToken)

Delete certificate discovery target

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { DeleteCertificateDiscoveryTargetRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    target: target_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies DeleteCertificateDiscoveryTargetRequest;

  try {
    const data = await api.deleteCertificateDiscoveryTarget(body);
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
| **target** | `string` |  | [Defaults to `undefined`] |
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
| **204** | Discovery target and observation removed |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## destroyCertificateAuthorityKey

> destroyCertificateAuthorityKey(organization, project, ca, xCSRFToken)

Destroy certificate authority key

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { DestroyCertificateAuthorityKeyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies DestroyCertificateAuthorityKeyRequest;

  try {
    const data = await api.destroyCertificateAuthorityKey(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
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
| **204** | Encrypted CA private key destroyed; public certificate inventory retained |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getACMEHTTP01Challenge

> string getACMEHTTP01Challenge(token)

Get acmehttp 01 challenge

Public, short-lived HTTP-01 key authorization. DNS-01 and TLS-ALPN-01 do not use this endpoint.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { GetACMEHTTP01ChallengeRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    token: token_example,
  } satisfies GetACMEHTTP01ChallengeRequest;

  try {
    const data = await api.getACMEHTTP01Challenge(body);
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
| **token** | `string` |  | [Defaults to `undefined`] |

### Return type

**string**

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `text/plain`, `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Key authorization as plain text |  -  |
| **404** | Resource not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getCertificate

> HORUSCertificate getCertificate(organization, project, certificate)

Get certificate

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { GetCertificateRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    certificate: certificate_example,
  } satisfies GetCertificateRequest;

  try {
    const data = await api.getCertificate(body);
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
| **certificate** | `string` |  | [Defaults to `undefined`] |

### Return type

[**HORUSCertificate**](HORUSCertificate.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Public X.509 certificate and lifecycle metadata |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getCertificateRevocationList

> Blob getCertificateRevocationList(ca)

Get certificate revocation list

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { GetCertificateRevocationListRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new HORUSPKIApi();

  const body = {
    // string
    ca: ca_example,
  } satisfies GetCertificateRevocationListRequest;

  try {
    const data = await api.getCertificateRevocationList(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |

### Return type

**Blob**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/pkix-crl`, `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | DER encoded X.509 CRL |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getPublicCACertificate

> string getPublicCACertificate(ca)

Get public CA certificate

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { GetPublicCACertificateRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const api = new HORUSPKIApi();

  const body = {
    // string
    ca: ca_example,
  } satisfies GetPublicCACertificateRequest;

  try {
    const data = await api.getPublicCACertificate(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |

### Return type

**string**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/x-pem-file`, `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | PEM encoded public CA certificate |  -  |
| **404** | Resource not found |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## importExternalCertificateAuthority

> HORUSCertificateAuthority importExternalCertificateAuthority(organization, project, hORUSExternalCAInput, xCSRFToken)

Import external certificate authority

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ImportExternalCertificateAuthorityRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // HORUSExternalCAInput
    hORUSExternalCAInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ImportExternalCertificateAuthorityRequest;

  try {
    const data = await api.importExternalCertificateAuthority(body);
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
| **hORUSExternalCAInput** | [HORUSExternalCAInput](HORUSExternalCAInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificateAuthority**](HORUSCertificateAuthority.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Imported external CA public certificate; no signing key is stored |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## importOfflineIntermediateCertificate

> HORUSCertificateAuthority importOfflineIntermediateCertificate(organization, project, request, importOfflineIntermediateCertificateRequest, xCSRFToken)

Import offline intermediate certificate

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ImportOfflineIntermediateCertificateOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    request: request_example,
    // ImportOfflineIntermediateCertificateRequest
    importOfflineIntermediateCertificateRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies ImportOfflineIntermediateCertificateOperationRequest;

  try {
    const data = await api.importOfflineIntermediateCertificate(body);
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
| **request** | `string` |  | [Defaults to `undefined`] |
| **importOfflineIntermediateCertificateRequest** | [ImportOfflineIntermediateCertificateRequest](ImportOfflineIntermediateCertificateRequest.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificateAuthority**](HORUSCertificateAuthority.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Imported the certificate signed for this pending CA request |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## issueACMECertificate

> HORUSCertificate issueACMECertificate(organization, project, account, provider, hORUSIssueInput, xCSRFToken)

Issue ACME certificate

DNS-01 issuance uses a configured provider; the API token remains an ANUBIS secret.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { IssueACMECertificateRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    account: account_example,
    // string
    provider: provider_example,
    // HORUSIssueInput
    hORUSIssueInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies IssueACMECertificateRequest;

  try {
    const data = await api.issueACMECertificate(body);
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
| **account** | `string` |  | [Defaults to `undefined`] |
| **provider** | `string` |  | [Defaults to `undefined`] |
| **hORUSIssueInput** | [HORUSIssueInput](HORUSIssueInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificate**](HORUSCertificate.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Issued and verified ACME certificate chain |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## issueACMECertificateHTTP01OrTLSALPN01

> HORUSCertificate issueACMECertificateHTTP01OrTLSALPN01(organization, project, account, hORUSIssueInput, xCSRFToken)

Issue ACME certificate HTTP 01 or tlsalpn 01

Issues using HTTP-01 or TLS-ALPN-01. HTTP-01 requires public routing of /.well-known/acme-challenge/ to HORUS. TLS-ALPN-01 requires HORUS_TLS_ALPN_ADDR to receive public TCP/443 challenge connections.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { IssueACMECertificateHTTP01OrTLSALPN01Request } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    account: account_example,
    // HORUSIssueInput
    hORUSIssueInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies IssueACMECertificateHTTP01OrTLSALPN01Request;

  try {
    const data = await api.issueACMECertificateHTTP01OrTLSALPN01(body);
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
| **account** | `string` |  | [Defaults to `undefined`] |
| **hORUSIssueInput** | [HORUSIssueInput](HORUSIssueInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificate**](HORUSCertificate.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Issued and verified ACME certificate chain |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## issueCertificate

> HORUSCertificate issueCertificate(organization, project, ca, hORUSIssueInput, xCSRFToken)

Issue certificate

Workload identities may call this operation with certificate.issue permission; CA private keys are never returned.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { IssueCertificateRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // HORUSIssueInput
    hORUSIssueInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies IssueCertificateRequest;

  try {
    const data = await api.issueCertificate(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
| **hORUSIssueInput** | [HORUSIssueInput](HORUSIssueInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificate**](HORUSCertificate.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Issued public certificate after ANUBIS signing and durable audit |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listACMEAccounts

> ListACMEAccounts200Response listACMEAccounts(organization, project)

List ACME accounts

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ListACMEAccountsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies ListACMEAccountsRequest;

  try {
    const data = await api.listACMEAccounts(body);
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

[**ListACMEAccounts200Response**](ListACMEAccounts200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Configured ACME accounts |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listCertificateAuthorities

> ListCertificateAuthorities200Response listCertificateAuthorities(organization, project)

List certificate authorities

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ListCertificateAuthoritiesRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies ListCertificateAuthoritiesRequest;

  try {
    const data = await api.listCertificateAuthorities(body);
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

[**ListCertificateAuthorities200Response**](ListCertificateAuthorities200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Certificate authorities |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listCertificateDiscoveryTargets

> ListCertificateDiscoveryTargets200Response listCertificateDiscoveryTargets(organization, project)

List certificate discovery targets

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ListCertificateDiscoveryTargetsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies ListCertificateDiscoveryTargetsRequest;

  try {
    const data = await api.listCertificateDiscoveryTargets(body);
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

[**ListCertificateDiscoveryTargets200Response**](ListCertificateDiscoveryTargets200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Certificate discovery targets |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listCertificates

> ListCertificates200Response listCertificates(organization, project)

List certificates

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ListCertificatesRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies ListCertificatesRequest;

  try {
    const data = await api.listCertificates(body);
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

[**ListCertificates200Response**](ListCertificates200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Issued certificate inventory |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listDNSProviders

> ListDNSProviders200Response listDNSProviders(organization, project)

List DNS providers

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ListDNSProvidersRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies ListDNSProvidersRequest;

  try {
    const data = await api.listDNSProviders(body);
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

[**ListDNSProviders200Response**](ListDNSProviders200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Configured DNS providers |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## listPendingCARequests

> ListPendingCARequests200Response listPendingCARequests(organization, project)

List pending CA requests

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { ListPendingCARequestsRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
  } satisfies ListPendingCARequestsRequest;

  try {
    const data = await api.listPendingCARequests(body);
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

[**ListPendingCARequests200Response**](ListPendingCARequests200Response.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Pending offline CA signing requests |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## recoverCompromisedCA

> recoverCompromisedCA(organization, project, ca, xCSRFToken)

Recover compromised CA

Revokes the CA and descendants, revokes their leaf certificates, destroys managed descendant signing keys, and republishes the parent CRL when available. A compromised root still requires out-of-band trust-store replacement.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { RecoverCompromisedCARequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RecoverCompromisedCARequest;

  try {
    const data = await api.recoverCompromisedCA(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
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
| **204** | Authority marked compromised and affected managed keys destroyed |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## renewACMECertificate

> HORUSCertificate renewACMECertificate(organization, project, account, provider, certificate, hORUSIssueInput, xCSRFToken)

Renew ACME certificate

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { RenewACMECertificateRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    account: account_example,
    // string
    provider: provider_example,
    // string
    certificate: certificate_example,
    // HORUSIssueInput
    hORUSIssueInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RenewACMECertificateRequest;

  try {
    const data = await api.renewACMECertificate(body);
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
| **account** | `string` |  | [Defaults to `undefined`] |
| **provider** | `string` |  | [Defaults to `undefined`] |
| **certificate** | `string` |  | [Defaults to `undefined`] |
| **hORUSIssueInput** | [HORUSIssueInput](HORUSIssueInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificate**](HORUSCertificate.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Replacement ACME certificate issued and old certificate marked superseded |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## renewACMECertificateHTTP01OrTLSALPN01

> HORUSCertificate renewACMECertificateHTTP01OrTLSALPN01(organization, project, account, certificate, hORUSIssueInput, xCSRFToken)

Renew ACME certificate HTTP 01 or tlsalpn 01

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { RenewACMECertificateHTTP01OrTLSALPN01Request } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    account: account_example,
    // string
    certificate: certificate_example,
    // HORUSIssueInput
    hORUSIssueInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RenewACMECertificateHTTP01OrTLSALPN01Request;

  try {
    const data = await api.renewACMECertificateHTTP01OrTLSALPN01(body);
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
| **account** | `string` |  | [Defaults to `undefined`] |
| **certificate** | `string` |  | [Defaults to `undefined`] |
| **hORUSIssueInput** | [HORUSIssueInput](HORUSIssueInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificate**](HORUSCertificate.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Replacement ACME certificate issued and old certificate marked superseded |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## renewCertificate

> HORUSCertificate renewCertificate(organization, project, certificate, hORUSIssueInput, xCSRFToken)

Renew certificate

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { RenewCertificateRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    certificate: certificate_example,
    // HORUSIssueInput
    hORUSIssueInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RenewCertificateRequest;

  try {
    const data = await api.renewCertificate(body);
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
| **certificate** | `string` |  | [Defaults to `undefined`] |
| **hORUSIssueInput** | [HORUSIssueInput](HORUSIssueInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificate**](HORUSCertificate.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Replacement certificate issued; the prior certificate is marked superseded |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## revokeCertificate

> revokeCertificate(organization, project, certificate, revokeCertificateRequest, xCSRFToken)

Revoke certificate

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { RevokeCertificateOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    certificate: certificate_example,
    // RevokeCertificateRequest
    revokeCertificateRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RevokeCertificateOperationRequest;

  try {
    const data = await api.revokeCertificate(body);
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
| **certificate** | `string` |  | [Defaults to `undefined`] |
| **revokeCertificateRequest** | [RevokeCertificateRequest](RevokeCertificateRequest.md) |  | |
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
| **204** | Certificate revoked and cached CRL invalidated |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## rolloverACMEAccountKey

> rolloverACMEAccountKey(organization, project, account, xCSRFToken)

Rollover ACME account key

Creates a replacement protected key, rolls the registered ACME account key, and retains a recoverable pending key reference across interruptions.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { RolloverACMEAccountKeyRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    account: account_example,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RolloverACMEAccountKeyRequest;

  try {
    const data = await api.rolloverACMEAccountKey(body);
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
| **account** | `string` |  | [Defaults to `undefined`] |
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
| **204** | ACME account key rolled over |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## rolloverIntermediateCA

> HORUSCertificateAuthority rolloverIntermediateCA(organization, project, ca, hORUSCAInput, xCSRFToken)

Rollover intermediate CA

Creates a new intermediate under the same parent and disables issuance from the old intermediate. Previously issued leaf certificates retain their old chain.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { RolloverIntermediateCARequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // HORUSCAInput
    hORUSCAInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RolloverIntermediateCARequest;

  try {
    const data = await api.rolloverIntermediateCA(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
| **hORUSCAInput** | [HORUSCAInput](HORUSCAInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificateAuthority**](HORUSCertificateAuthority.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Replacement intermediate created and linked to the previous CA |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## rolloverRootCA

> HORUSCertificateAuthority rolloverRootCA(organization, project, ca, hORUSCAInput, xCSRFToken)

Rollover root CA

Creates an independent replacement root, links it to the previous root, and disables issuance throughout the old CA hierarchy. Existing certificate chains are unchanged; the operator distributes the replacement root to relying parties out of band. The new root is not cross-signed by the previous one.

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { RolloverRootCARequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // HORUSCAInput
    hORUSCAInput: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies RolloverRootCARequest;

  try {
    const data = await api.rolloverRootCA(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
| **hORUSCAInput** | [HORUSCAInput](HORUSCAInput.md) |  | |
| **xCSRFToken** | `string` | Required for cookie-authenticated mutations; not used with bearer tokens. | [Optional] [Defaults to `undefined`] |

### Return type

[**HORUSCertificateAuthority**](HORUSCertificateAuthority.md)

### Authorization

[BrowserSession](../README.md#BrowserSession), [BearerToken](../README.md#BearerToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Replacement root created and old hierarchy disabled |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## setCertificateAuthorityStatus

> setCertificateAuthorityStatus(organization, project, ca, setCertificateAuthorityStatusRequest, xCSRFToken)

Set certificate authority status

### Example

```ts
import {
  Configuration,
  HORUSPKIApi,
} from '@rivergate-dev/sdk';
import type { SetCertificateAuthorityStatusOperationRequest } from '@rivergate-dev/sdk';

async function example() {
  console.log("🚀 Testing @rivergate-dev/sdk SDK...");
  const config = new Configuration({ 
    // To configure API key authorization: BrowserSession
    apiKey: "YOUR API KEY",
    // Configure HTTP bearer authorization: BearerToken
    accessToken: "YOUR BEARER TOKEN",
  });
  const api = new HORUSPKIApi(config);

  const body = {
    // string
    organization: organization_example,
    // string
    project: project_example,
    // string
    ca: ca_example,
    // SetCertificateAuthorityStatusRequest
    setCertificateAuthorityStatusRequest: ...,
    // string | Required for cookie-authenticated mutations; not used with bearer tokens. (optional)
    xCSRFToken: xCSRFToken_example,
  } satisfies SetCertificateAuthorityStatusOperationRequest;

  try {
    const data = await api.setCertificateAuthorityStatus(body);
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
| **ca** | `string` |  | [Defaults to `undefined`] |
| **setCertificateAuthorityStatusRequest** | [SetCertificateAuthorityStatusRequest](SetCertificateAuthorityStatusRequest.md) |  | |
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
| **204** | CA status updated |  -  |
| **400** | Request is invalid |  -  |
| **403** | Authentication succeeded but the operation is not authorized |  -  |
| **404** | Resource not found |  -  |
| **409** | Resource conflicts with current state |  -  |
| **503** | Dependency unavailable or durable operation could not commit |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


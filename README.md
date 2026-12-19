# Rivergate TypeScript SDK

Typed TypeScript client for Rivergate ANUBIS, HORUS and OSIRIS APIs. It includes secrets and versions, project KMS, workload identity, dynamic credentials, certificate authorities and certificates, ACME, DNS providers, observability, operations and recovery. It works with browser Fetch and Node.js Fetch implementations.

## Install

```sh
npm install /path/to/rivergate-sdk-typescript
```

## Use

Exchange a projected Kubernetes ServiceAccount JWT or a trusted OIDC workload JWT for the five-minute Rivergate bearer token. Keep that token in memory and use HTTPS outside loopback.

```ts
import {
  AuthenticationApi,
  AnubisSecretsApi,
  Configuration,
} from "@rivergate-dev/sdk";

const origin = "https://rivergate.example.com";
const anonymous = new Configuration({ basePath: origin });
const auth = new AuthenticationApi(anonymous);
const token = await auth.exchangeWorkloadToken({
  exchangeWorkloadTokenRequest: {
    clusterId: "prod-cluster",
    workloadToken: projectedOidcJwt,
  },
});

const authenticated = new Configuration({
  basePath: origin,
  accessToken: token.access_token,
});
const secrets = new AnubisSecretsApi(authenticated);
const page = await secrets.listSecrets({
  organization: "org-id",
  project: "project-id",
  environment: "prod",
  limit: 100,
});
```

For a local HTTP deployment, use only a loopback origin such as `http://127.0.0.1:8080`. Never send workload JWTs or API tokens to a non-loopback HTTP URL. Configure Fetch through `Configuration` when the runtime needs a custom TLS or proxy setup.

## Build and regenerate

```sh
npm run build
./generate.sh
```

`spec/openapi.yaml` is the versioned contract snapshot. The source contract lives in [`rivergate/api/openapi.yaml`](https://github.com/rivergate-dev/rivergate/blob/main/api/openapi.yaml).

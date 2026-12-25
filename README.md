# tf_cloudflare
Terraform for personal Cloudflare

## How CI authenticates
No credentials are stored in this repository.

* **GCS state** (bucket `rmb-lab-tf_cloudflare`): GitHub OIDC via Workload Identity Federation
  (provider `gha-tf-cloudflare`, managed in `tf_gcp_rmb-lab`). The workflows use the WIF
  credentials file directly; no service account is impersonated. The bucket grants:
  * this repository (by `repository_id`): object read only, so PR plans run with `-lock=false`;
  * this repository's `apply` environment (`master` applies): object admin.
* **Cloudflare**: `CLOUDFLARE_API_TOKEN`, two GitHub secrets for zone `rmb938.me`:
  * repo secret: read-only token (`Zone.DNS` read), used by PR plans;
  * `apply` environment secret (branch policy `master`): write token (`Zone.DNS` edit).

## Running locally
```sh
export GOOGLE_OAUTH_ACCESS_TOKEN="$(gcloud auth print-access-token)"
export CLOUDFLARE_API_TOKEN=...   # a token for zone rmb938.me
terraform init
terraform plan
```

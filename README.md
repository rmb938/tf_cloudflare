# tf_cloudflare
Terraform for personal Cloudflare

## How CI authenticates
No credentials are stored in this repository.

* **GCS state** (bucket `rmb-lab-tf_cloudflare`): GitHub OIDC via Workload Identity Federation
  (provider `gha-tf-cloudflare`, managed in `tf_gcp_rmb-lab`). Terraform 0.13 can't read WIF
  credential files, so the workflows impersonate a service account and pass its access token as
  `GOOGLE_OAUTH_ACCESS_TOKEN`.
  * PR plans: `tf-cloudflare-plan@` (object read only; `-lock=false`).
  * `master` applies: `tf-cloudflare@` (object admin), impersonable only from the `apply` environment.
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

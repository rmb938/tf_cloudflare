terraform {
  # Credentials come from GOOGLE_APPLICATION_CREDENTIALS (in CI, the Workload Identity Federation
  # file written by google-github-actions/auth).
  backend "gcs" {
    bucket = "rmb-lab-tf_cloudflare"
  }

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "4.52.12"
    }
  }
}

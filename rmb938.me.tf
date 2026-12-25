locals {
  rmb938-me-zone-id = "554f658e8a66b895c7f12dbda6ab786f"
}

# PFSense
resource "cloudflare_record" "pfsense" {
  zone_id = local.rmb938-me-zone-id
  name    = "pfsense"
  content = "192.168.20.254"
  type    = "A"
}

# IPMI
resource "cloudflare_record" "freenas-ipmi" {
  zone_id = local.rmb938-me-zone-id
  name    = "freenas-ipmi"
  content = "192.168.20.1"
  type    = "A"
}

resource "cloudflare_record" "sora-ipmi" {
  zone_id = local.rmb938-me-zone-id
  name    = "sora-ipmi"
  content = "192.168.20.2"
  type    = "A"
}

# Named Servers
resource "cloudflare_record" "sora" {
  zone_id = local.rmb938-me-zone-id
  name    = "sora"
  content = "192.168.23.10"
  type    = "A"
}

resource "cloudflare_record" "riku" {
  zone_id = local.rmb938-me-zone-id
  name    = "riku"
  content = "192.168.23.11"
  type    = "A"
}

resource "cloudflare_record" "roxas" {
  zone_id = local.rmb938-me-zone-id
  name    = "roxas"
  content = "192.168.23.12"
  type    = "A"
}

resource "cloudflare_record" "roxas-ipmi" {
  zone_id = local.rmb938-me-zone-id
  name    = "roxas-ipmi"
  content = "192.168.20.12"
  type    = "A"
}

# FreeNAS Proxmox
resource "cloudflare_record" "freenas-pm" {
  zone_id = local.rmb938-me-zone-id
  name    = "freenas-pm"
  content = "192.168.23.39"
  type    = "A"
}

# FreeNAS
resource "cloudflare_record" "freenas" {
  zone_id = local.rmb938-me-zone-id
  name    = "freenas"
  content = "192.168.23.40"
  type    = "A"
}

# FreeNAS Apps
resource "cloudflare_record" "plex" {
  zone_id = local.rmb938-me-zone-id
  name    = "plex"
  content = "192.168.23.40"
  type    = "A"
}

# FreeNAS VMs
resource "cloudflare_record" "borg" {
  zone_id = local.rmb938-me-zone-id
  name    = "borg"
  content = "192.168.23.44"
  type    = "A"
}

# Mailgun
resource "cloudflare_record" "email-mail" {
  zone_id = local.rmb938-me-zone-id
  name    = "email.mail"
  content = "mailgun.org"
  type    = "CNAME"
}

resource "cloudflare_record" "mail-mx-10-a" {
  zone_id  = local.rmb938-me-zone-id
  name     = "mail"
  content  = "mxa.mailgun.org"
  priority = "10"
  type     = "MX"
}

resource "cloudflare_record" "mail-mx-10-b" {
  zone_id  = local.rmb938-me-zone-id
  name     = "mail"
  content  = "mxb.mailgun.org"
  priority = "10"
  type     = "MX"
}

resource "cloudflare_record" "mail-txt" {
  zone_id = local.rmb938-me-zone-id
  name    = "mail"
  content = "v=spf1 include:mailgun.org ~all"
  type    = "TXT"
}

resource "cloudflare_record" "pic-domainkey-mail" {
  zone_id = local.rmb938-me-zone-id
  name    = "pic._domainkey.mail"
  content = "k=rsa; p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDHRP6zGn4PhDJ0iv9WSqBxUjShf4I2QSGRqQXMeBk6+A8Etn9Kv03EY9jGIhm9gxZA7ElPIZbc0qKoS4jikpcvvievdxbw7p1fGfYfb9b98kTRNnvUPU4oC5ZE1ht1n1HH9epAEYi3HTHubW4MPFEU1MZyxLKxi3Y/VqLKecyr9QIDAQAB"
  type    = "TXT"
}

# Google
resource "cloudflare_record" "google-site-verification" {
  zone_id = local.rmb938-me-zone-id
  name    = "rmb938.me"
  content = "google-site-verification=PEprjAa7x8NQlsVotFJnXc2i8C_jLFiD9MyPp2K1Lts"
  type    = "TXT"
}

# Digital Ocean
resource "cloudflare_record" "do-ns1" {
  zone_id = local.rmb938-me-zone-id
  name    = "do"
  content = "ns1.digitalocean.com"
  type    = "NS"
}

resource "cloudflare_record" "do-ns2" {
  zone_id = local.rmb938-me-zone-id
  name    = "do"
  content = "ns2.digitalocean.com"
  type    = "NS"
}

resource "cloudflare_record" "do-ns3" {
  zone_id = local.rmb938-me-zone-id
  name    = "do"
  content = "ns3.digitalocean.com"
  type    = "NS"
}

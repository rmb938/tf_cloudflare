locals {
  rmb938-me-zone-id = "554f658e8a66b895c7f12dbda6ab786f"
}

# PFSense
resource "cloudflare_dns_record" "pfsense" {
  zone_id = local.rmb938-me-zone-id
  name    = "pfsense.rmb938.me"
  content = "192.168.20.254"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.pfsense
  to   = cloudflare_dns_record.pfsense
}

# IPMI
resource "cloudflare_dns_record" "freenas-ipmi" {
  zone_id = local.rmb938-me-zone-id
  name    = "freenas-ipmi.rmb938.me"
  content = "192.168.20.1"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.freenas-ipmi
  to   = cloudflare_dns_record.freenas-ipmi
}

resource "cloudflare_dns_record" "sora-ipmi" {
  zone_id = local.rmb938-me-zone-id
  name    = "sora-ipmi.rmb938.me"
  content = "192.168.20.2"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.sora-ipmi
  to   = cloudflare_dns_record.sora-ipmi
}

# Named Servers
resource "cloudflare_dns_record" "sora" {
  zone_id = local.rmb938-me-zone-id
  name    = "sora.rmb938.me"
  content = "192.168.23.10"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.sora
  to   = cloudflare_dns_record.sora
}

resource "cloudflare_dns_record" "riku" {
  zone_id = local.rmb938-me-zone-id
  name    = "riku.rmb938.me"
  content = "192.168.23.11"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.riku
  to   = cloudflare_dns_record.riku
}

resource "cloudflare_dns_record" "roxas" {
  zone_id = local.rmb938-me-zone-id
  name    = "roxas.rmb938.me"
  content = "192.168.23.12"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.roxas
  to   = cloudflare_dns_record.roxas
}

resource "cloudflare_dns_record" "roxas-ipmi" {
  zone_id = local.rmb938-me-zone-id
  name    = "roxas-ipmi.rmb938.me"
  content = "192.168.20.12"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.roxas-ipmi
  to   = cloudflare_dns_record.roxas-ipmi
}

# FreeNAS Proxmox
resource "cloudflare_dns_record" "freenas-pm" {
  zone_id = local.rmb938-me-zone-id
  name    = "freenas-pm.rmb938.me"
  content = "192.168.23.39"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.freenas-pm
  to   = cloudflare_dns_record.freenas-pm
}

# FreeNAS
resource "cloudflare_dns_record" "freenas" {
  zone_id = local.rmb938-me-zone-id
  name    = "freenas.rmb938.me"
  content = "192.168.23.40"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.freenas
  to   = cloudflare_dns_record.freenas
}

# FreeNAS Apps
resource "cloudflare_dns_record" "plex" {
  zone_id = local.rmb938-me-zone-id
  name    = "plex.rmb938.me"
  content = "192.168.23.40"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.plex
  to   = cloudflare_dns_record.plex
}

# FreeNAS VMs
resource "cloudflare_dns_record" "borg" {
  zone_id = local.rmb938-me-zone-id
  name    = "borg.rmb938.me"
  content = "192.168.23.44"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.borg
  to   = cloudflare_dns_record.borg
}

# Mailgun
resource "cloudflare_dns_record" "email-mail" {
  zone_id = local.rmb938-me-zone-id
  name    = "email.mail.rmb938.me"
  content = "mailgun.org"
  type    = "CNAME"
  ttl     = 1
}

moved {
  from = cloudflare_record.email-mail
  to   = cloudflare_dns_record.email-mail
}

resource "cloudflare_dns_record" "mail-mx-10-a" {
  zone_id  = local.rmb938-me-zone-id
  name     = "mail.rmb938.me"
  content  = "mxa.mailgun.org"
  priority = "10"
  type     = "MX"
  ttl      = 1
}

moved {
  from = cloudflare_record.mail-mx-10-a
  to   = cloudflare_dns_record.mail-mx-10-a
}

resource "cloudflare_dns_record" "mail-mx-10-b" {
  zone_id  = local.rmb938-me-zone-id
  name     = "mail.rmb938.me"
  content  = "mxb.mailgun.org"
  priority = "10"
  type     = "MX"
  ttl      = 1
}

moved {
  from = cloudflare_record.mail-mx-10-b
  to   = cloudflare_dns_record.mail-mx-10-b
}

resource "cloudflare_dns_record" "mail-txt" {
  zone_id = local.rmb938-me-zone-id
  name    = "mail.rmb938.me"
  content = "v=spf1 include:mailgun.org ~all"
  type    = "TXT"
  ttl     = 1
}

moved {
  from = cloudflare_record.mail-txt
  to   = cloudflare_dns_record.mail-txt
}

resource "cloudflare_dns_record" "pic-domainkey-mail" {
  zone_id = local.rmb938-me-zone-id
  name    = "pic._domainkey.mail.rmb938.me"
  content = "k=rsa; p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDHRP6zGn4PhDJ0iv9WSqBxUjShf4I2QSGRqQXMeBk6+A8Etn9Kv03EY9jGIhm9gxZA7ElPIZbc0qKoS4jikpcvvievdxbw7p1fGfYfb9b98kTRNnvUPU4oC5ZE1ht1n1HH9epAEYi3HTHubW4MPFEU1MZyxLKxi3Y/VqLKecyr9QIDAQAB"
  type    = "TXT"
  ttl     = 1
}

moved {
  from = cloudflare_record.pic-domainkey-mail
  to   = cloudflare_dns_record.pic-domainkey-mail
}

# Google
resource "cloudflare_dns_record" "google-site-verification" {
  zone_id = local.rmb938-me-zone-id
  name    = "rmb938.me"
  content = "google-site-verification=PEprjAa7x8NQlsVotFJnXc2i8C_jLFiD9MyPp2K1Lts"
  type    = "TXT"
  ttl     = 1
}

moved {
  from = cloudflare_record.google-site-verification
  to   = cloudflare_dns_record.google-site-verification
}

# Digital Ocean
resource "cloudflare_dns_record" "do-ns1" {
  zone_id = local.rmb938-me-zone-id
  name    = "do.rmb938.me"
  content = "ns1.digitalocean.com"
  type    = "NS"
  ttl     = 1
}

moved {
  from = cloudflare_record.do-ns1
  to   = cloudflare_dns_record.do-ns1
}

resource "cloudflare_dns_record" "do-ns2" {
  zone_id = local.rmb938-me-zone-id
  name    = "do.rmb938.me"
  content = "ns2.digitalocean.com"
  type    = "NS"
  ttl     = 1
}

moved {
  from = cloudflare_record.do-ns2
  to   = cloudflare_dns_record.do-ns2
}

resource "cloudflare_dns_record" "do-ns3" {
  zone_id = local.rmb938-me-zone-id
  name    = "do.rmb938.me"
  content = "ns3.digitalocean.com"
  type    = "NS"
  ttl     = 1
}

moved {
  from = cloudflare_record.do-ns3
  to   = cloudflare_dns_record.do-ns3
}

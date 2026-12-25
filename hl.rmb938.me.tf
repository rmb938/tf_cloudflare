
resource "cloudflare_dns_record" "elasticsearch" {
  zone_id = local.rmb938-me-zone-id
  name    = "elasticsearch.us-homelab1.hl.rmb938.me"
  content = "192.168.23.45"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.elasticsearch
  to   = cloudflare_dns_record.elasticsearch
}

resource "cloudflare_dns_record" "wildcard-haproxy" {
  zone_id = local.rmb938-me-zone-id
  name    = "*.haproxy.us-homelab1.hl.rmb938.me"
  content = "haproxy-t1.us-homelab1.hl.rmb938.me"
  type    = "CNAME"
  ttl     = 1
}

moved {
  from = cloudflare_record.wildcard-haproxy
  to   = cloudflare_dns_record.wildcard-haproxy
}

resource "cloudflare_dns_record" "haproxy-t1" {
  zone_id = local.rmb938-me-zone-id
  name    = "haproxy-t1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.46"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.haproxy-t1
  to   = cloudflare_dns_record.haproxy-t1
}

resource "cloudflare_dns_record" "haproxy-t1-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "haproxy-t1-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.47"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.haproxy-t1-1
  to   = cloudflare_dns_record.haproxy-t1-1
}

resource "cloudflare_dns_record" "haproxy-t1-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "haproxy-t1-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.48"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.haproxy-t1-2
  to   = cloudflare_dns_record.haproxy-t1-2
}

resource "cloudflare_dns_record" "haproxy-t2-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "haproxy-t2-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.49"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.haproxy-t2-1
  to   = cloudflare_dns_record.haproxy-t2-1
}

resource "cloudflare_dns_record" "haproxy-t2-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "haproxy-t2-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.50"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.haproxy-t2-2
  to   = cloudflare_dns_record.haproxy-t2-2
}

resource "cloudflare_dns_record" "step-ca-ra" {
  zone_id = local.rmb938-me-zone-id
  name    = "step-ca.us-homelab1.hl.rmb938.me"
  content = "192.168.23.51"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.step-ca-ra
  to   = cloudflare_dns_record.step-ca-ra
}

resource "cloudflare_dns_record" "openbao-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openbao-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.52"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openbao-1
  to   = cloudflare_dns_record.openbao-1
}

resource "cloudflare_dns_record" "openbao-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openbao-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.53"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openbao-2
  to   = cloudflare_dns_record.openbao-2
}

resource "cloudflare_dns_record" "openbao-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openbao-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.54"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openbao-3
  to   = cloudflare_dns_record.openbao-3
}

resource "cloudflare_dns_record" "hashi-consul-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "hashi-consul-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.55"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.hashi-consul-1
  to   = cloudflare_dns_record.hashi-consul-1
}

resource "cloudflare_dns_record" "hashi-consul-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "hashi-consul-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.56"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.hashi-consul-2
  to   = cloudflare_dns_record.hashi-consul-2
}

resource "cloudflare_dns_record" "hashi-consul-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "hashi-consul-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.57"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.hashi-consul-3
  to   = cloudflare_dns_record.hashi-consul-3
}

resource "cloudflare_dns_record" "prometheus" {
  zone_id = local.rmb938-me-zone-id
  name    = "prometheus.us-homelab1.hl.rmb938.me"
  content = "192.168.23.58"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.prometheus
  to   = cloudflare_dns_record.prometheus
}

resource "cloudflare_dns_record" "openstack-postgres-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-postgres-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.70"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-postgres-1
  to   = cloudflare_dns_record.openstack-postgres-1
}

resource "cloudflare_dns_record" "openstack-postgres-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-postgres-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.71"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-postgres-2
  to   = cloudflare_dns_record.openstack-postgres-2
}

resource "cloudflare_dns_record" "openstack-postgres-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-postgres-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.72"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-postgres-3
  to   = cloudflare_dns_record.openstack-postgres-3
}

resource "cloudflare_dns_record" "openstack-rabbitmq-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-rabbitmq-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.73"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-rabbitmq-1
  to   = cloudflare_dns_record.openstack-rabbitmq-1
}

resource "cloudflare_dns_record" "openstack-rabbitmq-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-rabbitmq-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.74"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-rabbitmq-2
  to   = cloudflare_dns_record.openstack-rabbitmq-2
}

resource "cloudflare_dns_record" "openstack-rabbitmq-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-rabbitmq-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.75"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-rabbitmq-3
  to   = cloudflare_dns_record.openstack-rabbitmq-3
}

resource "cloudflare_dns_record" "openstack-keystone-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-keystone-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.76"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-keystone-1
  to   = cloudflare_dns_record.openstack-keystone-1
}

resource "cloudflare_dns_record" "openstack-keystone-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-keystone-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.77"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-keystone-2
  to   = cloudflare_dns_record.openstack-keystone-2
}

resource "cloudflare_dns_record" "openstack-keystone-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-keystone-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.78"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-keystone-3
  to   = cloudflare_dns_record.openstack-keystone-3
}

resource "cloudflare_dns_record" "openstack-glance-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-glance-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.79"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-glance-1
  to   = cloudflare_dns_record.openstack-glance-1
}

resource "cloudflare_dns_record" "openstack-glance-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-glance-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.80"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-glance-2
  to   = cloudflare_dns_record.openstack-glance-2
}

resource "cloudflare_dns_record" "openstack-glance-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-glance-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.81"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-glance-3
  to   = cloudflare_dns_record.openstack-glance-3
}

resource "cloudflare_dns_record" "openstack-cinder-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-cinder-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.82"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-cinder-1
  to   = cloudflare_dns_record.openstack-cinder-1
}

resource "cloudflare_dns_record" "openstack-cinder-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-cinder-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.83"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-cinder-2
  to   = cloudflare_dns_record.openstack-cinder-2
}

resource "cloudflare_dns_record" "openstack-cinder-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-cinder-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.84"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-cinder-3
  to   = cloudflare_dns_record.openstack-cinder-3
}

resource "cloudflare_dns_record" "openstack-placement-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-placement-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.85"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-placement-1
  to   = cloudflare_dns_record.openstack-placement-1
}

resource "cloudflare_dns_record" "openstack-placement-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-placement-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.86"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-placement-2
  to   = cloudflare_dns_record.openstack-placement-2
}

resource "cloudflare_dns_record" "openstack-placement-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-placement-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.87"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-placement-3
  to   = cloudflare_dns_record.openstack-placement-3
}

resource "cloudflare_dns_record" "openstack-nova-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-nova-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.88"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-nova-1
  to   = cloudflare_dns_record.openstack-nova-1
}

resource "cloudflare_dns_record" "openstack-nova-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-nova-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.89"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-nova-2
  to   = cloudflare_dns_record.openstack-nova-2
}

resource "cloudflare_dns_record" "openstack-nova-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-nova-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.90"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-nova-3
  to   = cloudflare_dns_record.openstack-nova-3
}

resource "cloudflare_dns_record" "openstack-neutron-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-neutron-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.91"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-neutron-1
  to   = cloudflare_dns_record.openstack-neutron-1
}

resource "cloudflare_dns_record" "openstack-neutron-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-neutron-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.92"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-neutron-2
  to   = cloudflare_dns_record.openstack-neutron-2
}

resource "cloudflare_dns_record" "openstack-neutron-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-neutron-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.93"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-neutron-3
  to   = cloudflare_dns_record.openstack-neutron-3
}

resource "cloudflare_dns_record" "openstack-octavia-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-octavia-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.94"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-octavia-1
  to   = cloudflare_dns_record.openstack-octavia-1
}

resource "cloudflare_dns_record" "openstack-octavia-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-octavia-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.95"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-octavia-2
  to   = cloudflare_dns_record.openstack-octavia-2
}

resource "cloudflare_dns_record" "openstack-octavia-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-octavia-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.96"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-octavia-3
  to   = cloudflare_dns_record.openstack-octavia-3
}

resource "cloudflare_dns_record" "openstack-ovn-northd-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-ovn-northd-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.97"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-ovn-northd-1
  to   = cloudflare_dns_record.openstack-ovn-northd-1
}

resource "cloudflare_dns_record" "openstack-ovn-northd-2" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-ovn-northd-2.us-homelab1.hl.rmb938.me"
  content = "192.168.23.98"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-ovn-northd-2
  to   = cloudflare_dns_record.openstack-ovn-northd-2
}

resource "cloudflare_dns_record" "openstack-ovn-northd-3" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-ovn-northd-3.us-homelab1.hl.rmb938.me"
  content = "192.168.23.99"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-ovn-northd-3
  to   = cloudflare_dns_record.openstack-ovn-northd-3
}

resource "cloudflare_dns_record" "openstack-compute-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "openstack-compute-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.100"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.openstack-compute-1
  to   = cloudflare_dns_record.openstack-compute-1
}

resource "cloudflare_dns_record" "devstack" {
  zone_id = local.rmb938-me-zone-id
  name    = "devstack.us-homelab1.hl.rmb938.me"
  content = "192.168.23.101"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.devstack
  to   = cloudflare_dns_record.devstack
}

resource "cloudflare_dns_record" "minio-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "minio-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.102"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.minio-1
  to   = cloudflare_dns_record.minio-1
}

resource "cloudflare_dns_record" "clickhouse-1" {
  zone_id = local.rmb938-me-zone-id
  name    = "clickhouse-1.us-homelab1.hl.rmb938.me"
  content = "192.168.23.103"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.clickhouse-1
  to   = cloudflare_dns_record.clickhouse-1
}

resource "cloudflare_dns_record" "minecraft" {
  zone_id = local.rmb938-me-zone-id
  name    = "minecraft.us-homelab1.hl.rmb938.me"
  content = "192.168.23.104"
  type    = "A"
  ttl     = 1
}

moved {
  from = cloudflare_record.minecraft
  to   = cloudflare_dns_record.minecraft
}

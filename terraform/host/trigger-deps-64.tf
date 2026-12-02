# Trigger dependency tests for Zabbix 6.4 (plan must show no changes after a fresh apply).

resource "zabbix_item" "zabbix64_deps" {
  provider   = zabbix.zabbix64
  name       = "Trapper for trigger tests"
  type       = 2
  value_type = 3
  key        = "trapper.deps.test"
  host_id    = zabbix_host.zabbix64_proxy_active.id
}

# dependencies explicitly empty
resource "zabbix_trigger" "zabbix64_deps_empty" {
  provider     = zabbix.zabbix64
  description  = "test-trigger-deps-empty"
  expression   = "last(/${zabbix_host.zabbix64_proxy_active.host}/${zabbix_item.zabbix64_deps.key})<1"
  priority     = 3
  dependencies = []
}

# dependencies attribute omitted
resource "zabbix_trigger" "zabbix64_deps_omitted" {
  provider    = zabbix.zabbix64
  description = "test-trigger-deps-omitted"
  expression  = "last(/${zabbix_host.zabbix64_proxy_active.host}/${zabbix_item.zabbix64_deps.key})<1"
  priority    = 3
}

# one real dependency
resource "zabbix_trigger" "zabbix64_deps_set" {
  provider     = zabbix.zabbix64
  description  = "test-trigger-deps-set"
  expression   = "last(/${zabbix_host.zabbix64_proxy_active.host}/${zabbix_item.zabbix64_deps.key})<2"
  priority     = 3
  dependencies = [zabbix_trigger.zabbix64_deps_empty.id]
}

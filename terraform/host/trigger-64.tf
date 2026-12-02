resource "zabbix_trigger" "zabbix64" {
  provider     = zabbix.zabbix64
  status       = 0
  description  = "test-trigger"
  expression   = "last(/${zabbix_host.zabbix64.host}/${zabbix_item.zabbix64.key})<1"
  priority     = 3
  dependencies = []
  tags = {
    key   = "value"
    macro = "{$TEST}"
  }
}

resource "zabbix_trigger" "zabbix64_dep" {
  provider     = zabbix.zabbix64
  status       = 0
  description  = "test-trigger-dep"
  expression   = "last(/${zabbix_host.zabbix64.host}/${zabbix_item.zabbix64.key})<1"
  priority     = 3
  dependencies = [
    zabbix_trigger.zabbix64.id
  ]
  tags = {
    key   = "value"
    macro = "{$TEST}"
  }
}

output "zabbix_trigger_zabbix64" {
  value = zabbix_trigger.zabbix64
}
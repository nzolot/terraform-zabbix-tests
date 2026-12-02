resource "zabbix_trigger" "zabbix70" {
  provider     = zabbix.zabbix70
  status       = 0
  description  = "test-trigger"
  expression   = "last(/${zabbix_host.zabbix70.host}/${zabbix_item.zabbix70.key})<1"
  priority     = 3
  dependencies = []
  tags = {
    key   = "value"
    macro = "{$TEST}"
  }
}

resource "zabbix_trigger" "zabbix70_dep" {
  provider     = zabbix.zabbix70
  status       = 0
  description  = "test-trigger-dep"
  expression   = "last(/${zabbix_host.zabbix70.host}/${zabbix_item.zabbix70.key})<1"
  priority     = 3
  dependencies = [
    zabbix_trigger.zabbix70.id
  ]
  tags = {
    key   = "value"
    macro = "{$TEST}"
  }
}

output "zabbix_trigger_zabbix70" {
  value = zabbix_trigger.zabbix70
}
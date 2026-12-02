resource "zabbix_template" "zabbix64_child" {
  provider = zabbix.zabbix64
  host     = "child template"
  groups   = ["Templates"]
}

resource "zabbix_template" "zabbix64_parent" {
  provider        = zabbix.zabbix64
  host            = "parent template"
  groups          = ["Templates"]
  linked_template = [zabbix_template.zabbix64_child.id]
}

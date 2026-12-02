resource "zabbix_template" "zabbix62_child" {
  provider = zabbix.zabbix62
  host     = "child template"
  groups   = ["Templates"]
}

resource "zabbix_template" "zabbix62_parent" {
  provider        = zabbix.zabbix62
  host            = "parent template"
  groups          = ["Templates"]
  linked_template = [zabbix_template.zabbix62_child.id]
}

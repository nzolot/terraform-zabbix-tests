resource "zabbix_template" "zabbix70_child" {
  provider = zabbix.zabbix70
  host     = "child template"
  groups   = ["Templates"]
}

resource "zabbix_template" "zabbix70_parent" {
  provider        = zabbix.zabbix70
  host            = "parent template"
  groups          = ["Templates"]
  linked_template = [zabbix_template.zabbix70_child.id]
}

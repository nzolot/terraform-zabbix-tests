resource "zabbix_template" "zabbix60_child" {
  provider = zabbix.zabbix60
  host     = "child template"
  groups   = ["Templates"]
}

resource "zabbix_template" "zabbix60_parent" {
  provider        = zabbix.zabbix60
  host            = "parent template"
  groups          = ["Templates"]
  linked_template = [zabbix_template.zabbix60_child.id]
}

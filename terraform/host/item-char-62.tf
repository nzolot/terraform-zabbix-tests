# Character item without trends: Zabbix 7.0 rejects non-zero trends on non-numeric items.
resource "zabbix_item" "zabbix62_char" {
  provider   = zabbix.zabbix62
  name       = "Test character item"
  type       = 2
  value_type = 1
  key        = "char.test.terraform"
  delay      = "0"
  history    = "1w"
  host_id    = data.zabbix_host.zabbix62.host_id
}

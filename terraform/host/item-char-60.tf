# Character item without trends: Zabbix 7.0 rejects non-zero trends on non-numeric items.
resource "zabbix_item" "zabbix60_char" {
  provider   = zabbix.zabbix60
  name       = "Test character item"
  type       = 2
  value_type = 1
  key        = "char.test.terraform"
  delay      = "0"
  history    = "1w"
  host_id    = data.zabbix_host.zabbix60.host_id
}

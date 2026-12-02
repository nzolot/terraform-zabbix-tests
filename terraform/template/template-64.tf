provider "zabbix" {
  alias      = "zabbix64"
  server_url = "http://${var.zabbix_server_host}:8088/api_jsonrpc.php"
  user       = "Admin"
  password   = "zabbix"
}

# Zabbix 6.2+ keeps template groups apart from host groups
resource "zabbix_template" "zabbix64" {
  provider    = zabbix.zabbix64
  host        = "demo template"
  groups      = ["Templates"]
  description = "A basic template"
  macro = {
    EXAMPLE = "85"
  }
}

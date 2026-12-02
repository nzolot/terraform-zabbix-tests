provider "zabbix" {
  alias      = "zabbix70"
  server_url = "http://${var.zabbix_server_host}:8089/api_jsonrpc.php"
  user       = "Admin"
  password   = "zabbix"
}

# Zabbix 6.2+ keeps template groups apart from host groups
resource "zabbix_template" "zabbix70" {
  provider    = zabbix.zabbix70
  host        = "demo template"
  groups      = ["Templates"]
  description = "A basic template"
  macro = {
    EXAMPLE = "85"
  }
}

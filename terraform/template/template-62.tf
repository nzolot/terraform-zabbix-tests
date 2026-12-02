provider "zabbix" {
  alias      = "zabbix62"
  server_url = "http://${var.zabbix_server_host}:8087/api_jsonrpc.php"
  user       = "Admin"
  password   = "zabbix"
}

# Zabbix 6.2+ keeps template groups apart from host groups
resource "zabbix_template" "zabbix62" {
  provider    = zabbix.zabbix62
  host        = "demo template"
  groups      = ["Templates"]
  description = "A basic template"
  macro = {
    EXAMPLE = "85"
  }
}

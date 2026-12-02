provider "zabbix" {
  alias      = "zabbix64"
  server_url = "http://${var.zabbix_server_host}:8088/api_jsonrpc.php"
  user       = "Admin"
  password   = "zabbix"
}

resource "zabbix_host_group" "zabbix64" {
  provider = zabbix.zabbix64
  name     = "Test Group"
}

resource "zabbix_host" "zabbix64" {
  provider  = zabbix.zabbix64
  name      = "test-host"
  host      = "test-host"
  monitored = true
  groups    = [zabbix_host_group.zabbix64.name]
  macro     = {
    KEY = "value"
  }
  tags = {
    test = "yes"
  }
  templates = []

  interfaces {
    ip   = "127.0.0.1"
    dns  = "test.local"
    main = true
  }
}

output "zabbix_host_zabbix64" {
  value = zabbix_host.zabbix64
}

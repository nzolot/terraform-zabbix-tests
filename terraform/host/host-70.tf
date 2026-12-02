provider "zabbix" {
  alias      = "zabbix70"
  server_url = "http://${var.zabbix_server_host}:8089/api_jsonrpc.php"
  user       = "Admin"
  password   = "zabbix"
}

resource "zabbix_host_group" "zabbix70" {
  provider = zabbix.zabbix70
  name     = "Test Group"
}

resource "zabbix_host" "zabbix70" {
  provider  = zabbix.zabbix70
  name      = "test-host"
  host      = "test-host"
  monitored = true
  groups    = [zabbix_host_group.zabbix70.name]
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

output "zabbix_host_zabbix70" {
  value = zabbix_host.zabbix70
}

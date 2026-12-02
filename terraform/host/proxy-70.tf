# Proxy tests for Zabbix 7.0: one active and one passive proxy, each with a host monitored through it.

resource "zabbix_proxy" "zabbix70_active" {
  provider = zabbix.zabbix70
  host     = "test-proxy-active"
  passive  = false
  address  = "1.1.1.3"
}

resource "zabbix_proxy" "zabbix70_passive" {
  provider = zabbix.zabbix70
  host     = "test-proxy-passive"
  passive  = true

  interfaces {
    ip   = "127.0.0.1"
    dns  = ""
    port = "10051"
  }
}

resource "zabbix_host" "zabbix70_proxy_active" {
  provider     = zabbix.zabbix70
  name         = "test-host-proxy-active"
  host         = "test-host-proxy-active"
  monitored    = true
  groups       = [zabbix_host_group.zabbix70.name]
  templates    = []
  proxy_hostid = zabbix_proxy.zabbix70_active.id

  interfaces {
    ip   = "127.0.0.1"
    dns  = "test.local"
    main = true
  }
}

resource "zabbix_host" "zabbix70_proxy_passive" {
  provider     = zabbix.zabbix70
  name         = "test-host-proxy-passive"
  host         = "test-host-proxy-passive"
  monitored    = true
  groups       = [zabbix_host_group.zabbix70.name]
  templates    = []
  proxy_hostid = zabbix_proxy.zabbix70_passive.id

  interfaces {
    ip   = "127.0.0.1"
    dns  = "test.local"
    main = true
  }
}

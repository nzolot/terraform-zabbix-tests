# Proxy tests for Zabbix 6.2: one active and one passive proxy, each with a host monitored through it.

resource "zabbix_proxy" "zabbix62_active" {
  provider = zabbix.zabbix62
  host     = "test-proxy-active"
  passive  = false
  address  = "1.1.1.3"
}

resource "zabbix_proxy" "zabbix62_passive" {
  provider = zabbix.zabbix62
  host     = "test-proxy-passive"
  passive  = true

  interfaces {
    ip   = "127.0.0.1"
    dns  = ""
    port = "10051"
  }
}

resource "zabbix_host" "zabbix62_proxy_active" {
  provider     = zabbix.zabbix62
  name         = "test-host-proxy-active"
  host         = "test-host-proxy-active"
  monitored    = true
  groups       = [zabbix_host_group.zabbix62.name]
  templates    = []
  proxy_hostid = zabbix_proxy.zabbix62_active.id

  interfaces {
    ip   = "127.0.0.1"
    dns  = "test.local"
    main = true
  }
}

resource "zabbix_host" "zabbix62_proxy_passive" {
  provider     = zabbix.zabbix62
  name         = "test-host-proxy-passive"
  host         = "test-host-proxy-passive"
  monitored    = true
  groups       = [zabbix_host_group.zabbix62.name]
  templates    = []
  proxy_hostid = zabbix_proxy.zabbix62_passive.id

  interfaces {
    ip   = "127.0.0.1"
    dns  = "test.local"
    main = true
  }
}

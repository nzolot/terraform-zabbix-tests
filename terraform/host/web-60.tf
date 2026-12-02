resource "zabbix_web_check" "zabbix60" {
  provider = zabbix.zabbix60

  host_id = data.zabbix_host.zabbix60.host_id
  name    = "Service accounts check"

  delay   = "{$WEB_UPDATE_INTERVAL}"
  retries = 3

  headers = {
    test = "yes"
  }

  steps {
    order  = "1"
    name   = "Service accounts check on /lifecycle/health"
    url    = "{$API_BASE_URL}/v1/accounts/lifecycle/health"
    headers = {
      ApiKey = "{$TENANT_KEY}"
    }
    status_codes  = "200"
  }

  steps {
    order  = "2"
    name   = "Service accounts check on /"
    url    = "{$API_BASE_URL}/v1/accounts"
    headers = {
      Content-Type = "application/json"
      apikey       = "{$TENANT_KEY}"
    }
    status_codes  = "200"
    search_string = "\"data\":"
  }
}

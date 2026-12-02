variable "zabbix_server_host" {
  description = "Hostname or IP of the machine where the Zabbix web containers publish their ports (the docker node)."
  type        = string
  default     = "127.0.0.1"
}

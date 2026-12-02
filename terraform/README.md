# Local provider installation (from provider src directory)

`make build

mkdir -p ~/.terraform.d/plugins/local/nzolot/zabbix/1.0.0/linux_amd64/

mv ../../../../bin/terraform-provider-zabbix ~/.terraform.d/plugins/local/nzolot/zabbix/1.0.0/linux_amd64/

`

# Testing against a remote docker node

All Zabbix web containers publish their ports on the machine running docker
(6.0: 8086, 6.2: 8087, 6.4: 8088, 7.0: 8089). The address used by the provider
is the `zabbix_server_host` variable (default `127.0.0.1`), defined in
`variables.tf` of each test directory (host, template, trigger).

If docker runs on another machine, pass its address:

`terraform apply -var zabbix_server_host=192.168.56.117`

or `export TF_VAR_zabbix_server_host=192.168.56.117`.

The helper scripts in `../shell` read `ZABBIX_HOST` (default `127.0.0.1`).

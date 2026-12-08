# easy-dnsdist
Simple container that just runs dnsdist

This is based on Alpine v3.24, which runs `dnsdist 2.0.12 (Lua 5.4.8)`

This container is for running `dnsdist` as a proxy to a number of
upstream DNS Servers, splitting queries by domain names.

The upstream servers can be either authoritative or recursive.

Becasue of this very limited, but useful, functionality, it uses a
very simple YAML config file format that gets translated
into the `dnsdist` native LUA config format.

## Example
```
allow: [ "0.0.0.0/0", "::/0" ]

pools:
  - name: default
    test: example.com
    servers:
      - 192.168.1.30
      - 192.168.3.41
      - 192.168.3.51
  - name: nameshake
    servers: [ 192.168.3.101 ]
    domains: [ "webmail.me" ]
```
`allow` lists permitted subnets.

`name` can be anything you want that is allowed by `dnsdist`. If you stick to
lowercase alpha, you should be safe. The special name `default` indicates the default pool.
The default pool gets any query that didn't match any other pool, so doesn't have a list of domains to filter on.

This example has two "pools", the first pool is the default pool &
has no `domains`, the second pool has a single server and only handles queries for domains ending
`webmail.me`.

If there is a list of domains, the first domain will be used for health checks.
Where there is no list of domains (for the default pool), the key word `test`
can be used to specify a domain for health checks. `test` can also be used to override the
automatic selection of the first domain.

Health checks always ask for the `SOA` record.

If no `test` domain is specified for the default pool, it falls back to the `dnsdist` default.

## Metrics

If you set both the environment variables `DNSDIST_STATS_KEY` and `DNSDIST_STATS_ACL` then
`dnsdist` will enable Prometheus style metrics on port `8083`.

`DNSDIST_STATS_KEY` : BASIC Authentication passsword

`DNSDIST_STATS_ACL` : list of IPs/subnets permitted to collect metrics

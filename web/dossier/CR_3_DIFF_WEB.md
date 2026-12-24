# CR_3_DIFF_WEB

identity: `web::FEDERATION_LEDGER_WEB` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 3
predecessor: `5c16f59e6cd8f4eab2385bffab9812af0c06fb3feed4ed2d7294815a2cd05d30` · baseline `d0afcf83a59abe85f6fa67f5ad44a8cd12961d4de7692c06f52a5a500931f05b`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.4@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
- {domain: web_wallet, release: web_wallet.1@local_unsigned.0}
- {domain: web_shop, release: web_shop.2@local_unsigned.0}
```

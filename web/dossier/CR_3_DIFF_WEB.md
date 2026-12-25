# CR_3_DIFF_WEB

identity: `web::FEDERATION_LEDGER_WEB` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 3
predecessor: `e1bf7e127d748747b87f2944083c0228e2ba1cab3edd69407d696e3c025c89aa` · baseline `15f7937031f36adc8d413391782ac7a61253f30c1cb223fcca8324a765a5bffe`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.4@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
- {domain: web_wallet, release: web_wallet.1@local_unsigned.0}
- {domain: web_shop, release: web_shop.2@local_unsigned.0}
```

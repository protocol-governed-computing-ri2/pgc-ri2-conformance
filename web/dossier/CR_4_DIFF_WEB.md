# CR_4_DIFF_WEB

identity: `web::FEDERATION_LEDGER_WEB` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 4
predecessor: `955ac16780d8312887dffa5d1da7c66f94aed532bc3f87d4f49155c9fe8f9096` · baseline `36866772911fbbc8ed61490f4bf0426cba08dd3975a4040de3435b9cd8ae8c5e`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.5@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
- {domain: web_wallet, release: web_wallet.1@local_unsigned.0}
- {domain: web_shop, release: web_shop.2@local_unsigned.0}
```

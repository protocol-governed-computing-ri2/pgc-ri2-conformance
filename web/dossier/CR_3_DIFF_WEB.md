# CR_3_DIFF_WEB

identity: `web::FEDERATION_LEDGER_WEB` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 3
predecessor: `19bf4f7be6bfb66c45a44a55dba834f05ac0b50624a73a8a4642ec29818b3d18` · baseline `a0a6725ccdee5090ae6c1882953cb6b6b0c5839582a3fc408104953c40d4b8b1`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.4@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
- {domain: web_wallet, release: web_wallet.1@local_unsigned.0}
- {domain: web_shop, release: web_shop.2@local_unsigned.0}
```

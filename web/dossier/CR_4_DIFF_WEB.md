# CR_4_DIFF_WEB

identity: `web::FEDERATION_LEDGER_WEB` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 4
predecessor: `0a371bde8618d432028ed3a530bbb76eba5b9053461df7511bfd95f07ec78c17` · baseline `cc30dfa81cc4927820ab355ff766108ef2000ba7ec50648e53efe2feab69c9f8`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.5@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
- {domain: web_wallet, release: web_wallet.1@local_unsigned.0}
- {domain: web_shop, release: web_shop.2@local_unsigned.0}
```

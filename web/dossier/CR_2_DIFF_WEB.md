# CR_2_DIFF_WEB

identity: `web::FEDERATION_LEDGER_WEB` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 2
predecessor: `0dc06ccaf1dc54e8a8d2d84442c925abaaf4415755d937fce029b8344da897f9` · baseline `a9f277e18ea0facab59f55803610af107c096fa86551c987e8867d1e2651b41a`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.3@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.1@local_unsigned.0}
- {domain: web_wallet, release: web_wallet.0@local_unsigned.0}
- {domain: web_shop, release: web_shop.1@local_unsigned.0}
```

### F-4 · requests · Which services may one member ask of another?
`many` · seeds `FPMF` · traces design 2a §7.4
fields: `caller`, a member whose workflow requests or asks the service; `provider`, the member that serves it; `service`, the C-7 service of the provider. The relay carries only these queued requests and their replies, and a caller asks only these interactive services
```yaml
- {caller: web_contacts, provider: web_mail_client, service: notice}
- {caller: web_mail_client, provider: web_contacts, service: address}
- {caller: web_contacts, provider: web_wallet, service: enroll}
- {caller: web_wallet, provider: web_contacts, service: pseudonym}
- {caller: web_contacts, provider: web_mail_client, service: wallet notice}
- {caller: web_contacts, provider: web_wallet, service: forget}
- {caller: web_shop, provider: web_contacts, service: shopper}
```

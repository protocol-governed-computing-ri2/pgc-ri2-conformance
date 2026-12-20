# CR_3_DIFF_CONFORMANCE

identity: `conformance::FEDERATION_LEDGER_CONFORMANCE` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 3
predecessor: `9913f4c3a3bf412db6337bb5326ad52710cb2939d1ef79192f94e2cad3ff8885` · baseline `e51a58b679f97cbc5aa6e7ab7ca003b75131b63d13204a4354df0b5ba714f06a`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.3@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
- {domain: web_wallet, release: web_wallet.0@local_unsigned.0}
```

### F-4 · requests · Which services may one member ask of another?
`many` · seeds `FPMF` · traces design 2a §7.4
fields: `caller`, a member whose workflow requests or asks the service; `provider`, the member that serves it; `service`, the C-7 service of the provider. The relay carries only these queued requests and their replies, and a caller asks only these interactive services
```yaml
- {caller: web_contacts, provider: web_mail_client, service: notice}
- {caller: web_mail_client, provider: web_contacts, service: address}
- {caller: web_contacts, provider: web_wallet, service: enroll}
```

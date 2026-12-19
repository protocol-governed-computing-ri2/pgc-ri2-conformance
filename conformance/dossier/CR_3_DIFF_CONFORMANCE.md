# CR_3_DIFF_CONFORMANCE

identity: `conformance::FEDERATION_LEDGER_CONFORMANCE` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 3
predecessor: `898ad764f31f2d5acad526cdd5263c200a32694cab928d56200694b80e3f6d35` · baseline `9935d9173e9df1fdc62960e9e46b41b199b60eeaca4f7effa16722b2bf23a887`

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

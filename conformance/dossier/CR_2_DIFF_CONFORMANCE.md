# CR_2_DIFF_CONFORMANCE

identity: `conformance::FEDERATION_LEDGER_CONFORMANCE` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 2
predecessor: `2d2e7bf993f47563bb2fda5ee2ee2a6f5570ccddd357bdf14fcf3260427ccafb` · baseline `656cf7e1b8f874e5ae7f4223ddb84a96c3f29ebce461a4a85964630a13f8568e`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.2@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
```

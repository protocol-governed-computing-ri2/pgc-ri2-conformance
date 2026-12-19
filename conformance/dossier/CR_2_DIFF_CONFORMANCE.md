# CR_2_DIFF_CONFORMANCE

identity: `conformance::FEDERATION_LEDGER_CONFORMANCE` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 2
predecessor: `a8ece52872bcbcf4943bd7c0ba153e909afa2536edb2f6de7fd7539c4cc9dfbd` · baseline `124cfbfd70b3429adc6cbcd758380e923c7466cf9bd6c2396d92ae29b1657cd9`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.2@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
```

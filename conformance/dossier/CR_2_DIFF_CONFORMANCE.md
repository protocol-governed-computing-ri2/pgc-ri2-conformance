# CR_2_DIFF_CONFORMANCE

identity: `conformance::FEDERATION_LEDGER_CONFORMANCE` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 2
predecessor: `cde8374e050710157e7083b5d4fb8edbce4692dc5fe08bdcd0de2a26306520eb` · baseline `ad175f3398ca0eaf317bcb25cdd02e4769fb6403901097a9548b659b00bf4aff`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.2@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
```

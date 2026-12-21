# CR_1_DIFF_CONFORMANCE

identity: `conformance::FEDERATION_LEDGER_CONFORMANCE` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 1
predecessor: `c0b3cdf982a03072c2e8a90eed8965a7f1e54a47a1f8cd6ff7f6fd3ab78506dc` · baseline `4443de43eb1e843aae869da67ea9518342a7152d85180dfde9adf0797a89e448`

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.2@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.1@local_unsigned.0}
```

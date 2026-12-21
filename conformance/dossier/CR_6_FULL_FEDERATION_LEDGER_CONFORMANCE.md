# CR_6_FULL_FEDERATION_LEDGER_CONFORMANCE

identity: `conformance::FEDERATION_LEDGER_CONFORMANCE` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 6
merges: `1ee22c2f57b24b4756d9be7679df55b2bd8b9f5443390e56f6996df824005f66` · `c8c03671e2209c95a320714d1018bd3df1b0d77da12238bf17427c9fd600585d`

## F. Federation

### F-1 · federation · What is the federation, who stewards it, and which platform judges it?
`value` · seeds `FPNP` · traces design 2a §2.3
fields: `name`; `purpose`; `steward`, the role that proposes each manifest version; `platform`, the platform profile whose policy judges the manifest
```yaml
name: conformance
purpose: RI-2's conformance domains, composed under their own authorities, so service requests between members run on real releases and their stores.
steward: federation_steward
platform: platform::PPNP_LOCAL_UNSIGNED
```

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.6@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.3@local_unsigned.0}
- {domain: web_wallet, release: web_wallet.3@local_unsigned.0}
- {domain: web_shop, release: web_shop.1@local_unsigned.0}
```

### F-3 · subscriptions · Which published events does one member take from another?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `publisher`, a member that publishes the event; `event`, the event's word; `subscriber`, the member whose event path takes it. The relay copies each listed event, and nothing else
```yaml
[]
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

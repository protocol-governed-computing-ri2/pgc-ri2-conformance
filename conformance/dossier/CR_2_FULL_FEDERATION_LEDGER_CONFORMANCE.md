# CR_2_FULL_FEDERATION_LEDGER_CONFORMANCE

identity: `conformance::FEDERATION_LEDGER_CONFORMANCE` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 2
merges: `2d2e7bf993f47563bb2fda5ee2ee2a6f5570ccddd357bdf14fcf3260427ccafb` · `f7ab32d044622da521726b3ce811e1546df18990d7ad075e8e4fe946924f8014`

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
- {domain: web_contacts, release: web_contacts.2@local_unsigned.0}
- {domain: web_mail_client, release: web_mail_client.2@local_unsigned.0}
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
```

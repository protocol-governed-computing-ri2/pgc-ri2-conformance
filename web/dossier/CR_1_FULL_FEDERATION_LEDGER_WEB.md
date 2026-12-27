# CR_1_FULL_FEDERATION_LEDGER_WEB

identity: `web::FEDERATION_LEDGER_WEB` · template `platform::FEDERATION_LEDGER_TEMPLATE` · cr 1
merges: `2c920ec823a82fc1c834e20c62b3bc13e00153ded6fd1422e56c18454bb5a93e` · `539a8ba10dd59295f68ce2c44193fdaced73c723aab17287b3defefb41b352e5`

## F. Federation

### F-1 · federation · What is the federation, who stewards it, and which platform judges it?
`value` · seeds `FPNP` · traces design 2a §2.3
fields: `name`; `purpose`; `steward`, the role that proposes each manifest version; `platform`, the platform profile whose policy judges the manifest
```yaml
name: web
purpose: RI-2's web domains, composed under their own authorities, so service requests between members run on real releases and their stores.
steward: federation_steward
platform: platform::PPNP_SIGNED_FEDERATED
```

### F-2 · members · Which domain releases does the federation compose?
`many` · seeds `FPMF` · traces design 2a §7.1
fields: `domain`; `release`, the release name, as `<domain>.<m>@<platform>.<n>`. The machine looks up the identity of its executable seal in the store: its binding, or its behavior when the release binds no component
```yaml
- {domain: web_contacts, release: web_contacts.1@signed_federated.0}
- {domain: web_mail_client, release: web_mail_client.0@signed_federated.0}
- {domain: web_wallet, release: web_wallet.0@signed_federated.0}
- {domain: web_shop, release: web_shop.0@signed_federated.0}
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
- {caller: web_contacts, provider: web_shop, service: forget}
```

### F-5 · duties · Which duties do the members owe together?
`many` · seeds `FPCN` · traces design 2a §7.5
fields: `duty`, its name; `rule`, one sentence: what each bound member must do; `concerns`, the class of data, kind of record or operation it is about; `covers`, one sentence: what that class covers; `action`, one of erase, keep, disclose, notify, withhold, perform or refrain; `recipient`, who learns something, for a duty to disclose, notify or withhold; `starts`, the `member` and its O-4 `event` that start the duty; `binds`, each member the duty binds, with the `service` of that member that takes the request and the reply outcome it `owes`; `within`, a whole number of seconds the bound members have; `exceptions`, the other duties that come before this one; `answers`, the actor of the starting member who answers for a missing reply; `reason`, why the members owe the duty. The starting member asks each bound member and joins the answers
```yaml
- duty: forget a person
  rule: When web_contacts forgets a person, each bound member erases what links its records to that person, and answers settled.
  concerns: link to a person
  covers: each field that ties a member's record to the person it is about
  action: erase
  starts:
    member: web_contacts
    event: contact forgotten
  binds:
    - member: web_wallet
      service: forget
      owes: settled
    - member: web_shop
      service: forget
      owes: settled
  within: 86400
  exceptions: []
  answers: contacts administrator
  reason: A person asks once to be forgotten, and every member that keeps a record about them must do it. web_mail_client keeps no record about a person, so the duty leaves it out.
```

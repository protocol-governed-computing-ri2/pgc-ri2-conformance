# CR_2 Contract · web_contacts

## Non-authoritative

> The conformance suite keeps this test change request beside its copy of web_contacts. It is no
> part of the domain's own history. It proves that a release retires a record type and drops a member event path. This change
> holds only what it changes: the tools compose it with CR_0 and CR_1 into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.no_notes` · The service keeps no notes. The note, its stages, the operation that adds one, its event, its listener, its term and its cases leave the service.
2. `policy.note_holds_back` · A note that remains holds the release back until someone removes it.
3. `purpose.same_as_before` · Every request, status and record of CR_0 and CR_1 other than the note stays as it states it.

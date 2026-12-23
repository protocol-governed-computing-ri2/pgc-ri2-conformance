# CR_1 · Open wallet

## Non-authoritative

> Only a person who holds the wallet operator role opens a wallet.

## Authoritative

### Test cases

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.unheld` | Gomer Adams never held the role | Gomer Adams, acting as the wallet operator, opens another ETH wallet for its User_ID | Refused with “You do not hold the role wallet operator.” Nothing changes |
| `case.revoked` | The owner assigned Gomer Adams the role, then revoked it | Gomer Adams, acting as the wallet operator, opens another ETH wallet for its User_ID | Refused with “You do not hold the role wallet operator.” Nothing changes |

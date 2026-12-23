# CASE_REQUESTS_WEB_SHOP

How each `web_shop` case of O-5 runs. `package_to_ledger.py` restates it from the specification
package's run cases, so the package stays the one source (D-47). Each case starts from an
empty store. The requests under `given` are the requests of the cases the run case names in
`after`, and each must end as its operation says it ends. Then the case's own request runs.

- **A caller is a person,** named by the `sample_name` of the actor the run case names.
- **`changes` lists every record the case's request changes,** from the workflow card's
  `affects`, when the case ends in the operation's success outcome. A created record holds at
  least the fields shown. An empty list means the store stays as it was.

## Machine block

```yaml
- case: 1
  caller: "shopkeeper"
  given: []
  request: {title: "Teapot", price: "2400"}
  changes:
    - {type: item, change: created, record: {stage: listed}}
- case: 2
  caller: "shopkeeper"
  given: []
  request: {title: "", price: "2400"}
  changes: []
- case: 3
  caller: "shopkeeper"
  given: []
  request: {title: "Teapot", price: "cheap"}
  changes: []
- case: 4
  caller: "shopkeeper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}}
  request: {title: "Teapot", price: "3000"}
  changes: []
- case: 5
  caller: "shopkeeper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
  request: {item: "@add_item_case_lists", barcode: "T-001"}
  changes:
    - {type: unit, change: created, record: {stage: on_shelf}}
- case: 6
  caller: "shopkeeper"
  given: []
  request: {item: "99", barcode: "T-009"}
  changes: []
- case: 7
  caller: "shopkeeper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}}
  request: {item: "@add_item_case_lists", barcode: "T-001"}
  changes: []
- case: 8
  caller: "shopkeeper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
  request: {item: "@add_item_case_lists", barcode: ""}
  changes: []
- case: 9
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}, as: record_customer_case_records}
  request: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}
  changes:
    - {type: unit, change: updated, record: {stage: ordered, customer: "@record_customer_case_records"}}
- case: 10
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}, as: record_customer_case_records}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
  request: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}
  changes: []
- case: 11
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}, as: record_customer_case_records}
  request: {unit: "99", customer: "7be2c41d"}
  changes: []
- case: 12
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes:
    - {type: unit, change: updated, record: {stage: paid}}
- case: 13
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 14
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
    - {caller: "shopper", operation: pay order, inputs: {unit: "@add_unit_case_on_shelf"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes:
    - {type: unit, change: updated, record: {stage: picked}}
- case: 15
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 16
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
    - {caller: "shopper", operation: pay order, inputs: {unit: "@add_unit_case_on_shelf"}}
    - {caller: "warehouse", operation: pick order, inputs: {unit: "@add_unit_case_on_shelf"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 17
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes:
    - {type: unit, change: updated, record: {stage: on_shelf}}
- case: 18
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
    - {caller: "shopper", operation: pay order, inputs: {unit: "@add_unit_case_on_shelf"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 19
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 20
  caller: "shopper"
  given: []
  request: {unit: "99"}
  changes: []
- case: 21
  caller: "shopper"
  given: []
  request: {title: "Teapot", price: "2400"}
  changes: []
- case: 22
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
    - {caller: "shopper", operation: pay order, inputs: {unit: "@add_unit_case_on_shelf"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 23
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
  request: {item: "@add_item_case_lists", barcode: "T-002"}
  changes: []
- case: 24
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}, as: record_customer_case_records}
  request: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}
  changes: []
- case: 25
  caller: "shopkeeper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 26
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
    - {caller: "shopper", operation: pay order, inputs: {unit: "@add_unit_case_on_shelf"}}
    - {caller: "warehouse", operation: pick order, inputs: {unit: "@add_unit_case_on_shelf"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 27
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 28
  caller: ""
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 29
  caller: "shopkeeper"
  given: []
  request: {wallet address: "7be2c41d"}
  changes:
    - {type: customer, change: created, record: {stage: recorded}}
- case: 30
  caller: "shopkeeper"
  given:
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}}
  request: {wallet address: "7be2c41d"}
  changes: []
- case: 31
  caller: "shopkeeper"
  given: []
  request: {wallet address: ""}
  changes: []
- case: 32
  caller: "shopper"
  given: []
  request: {wallet address: "7be2c41d"}
  changes: []
- case: 33
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
  request: {unit: "@add_unit_case_on_shelf", customer: "0c93aa5f"}
  changes: []
- case: 34
  caller: "shopper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "shopkeeper", operation: record customer, inputs: {wallet address: "7be2c41d"}, as: record_customer_case_records}
    - {caller: "shopper", operation: place order, inputs: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}}
    - {caller: "shopper", operation: cancel order, inputs: {unit: "@add_unit_case_on_shelf"}}
  request: {unit: "@add_unit_case_on_shelf", customer: "7be2c41d"}
  changes:
    - {type: unit, change: updated, record: {stage: ordered, customer: "@record_customer_case_records"}}
```

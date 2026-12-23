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
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes:
    - {type: order, change: created, record: {stage: ordered}}
- case: 10
  caller: "7a90c2ee"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}}
    - {caller: "7a90c2ee", operation: join shop, inputs: {}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 11
  caller: "d4b81f37"
  given:
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
  request: {unit: "99"}
  changes: []
- case: 12
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
  request: {order: "@place_order_case_orders"}
  changes:
    - {type: order, change: updated, record: {stage: paid}}
- case: 13
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "d4b81f37", operation: pay order, inputs: {order: "@place_order_case_orders"}}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 14
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "d4b81f37", operation: pay order, inputs: {order: "@place_order_case_orders"}}
  request: {order: "@place_order_case_orders"}
  changes:
    - {type: order, change: updated, record: {stage: picked}}
- case: 15
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 16
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "d4b81f37", operation: pay order, inputs: {order: "@place_order_case_orders"}}
    - {caller: "warehouse", operation: pick order, inputs: {order: "@place_order_case_orders"}}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 17
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
  request: {order: "@place_order_case_orders"}
  changes:
    - {type: order, change: removed}
- case: 18
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "d4b81f37", operation: pay order, inputs: {order: "@place_order_case_orders"}}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 19
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 20
  caller: "d4b81f37"
  given: []
  request: {unit: "99"}
  changes: []
- case: 21
  caller: "d4b81f37"
  given: []
  request: {title: "Teapot", price: "2400"}
  changes: []
- case: 22
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "d4b81f37", operation: pay order, inputs: {order: "@place_order_case_orders"}}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 23
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
  request: {item: "@add_item_case_lists", barcode: "T-002"}
  changes: []
- case: 24
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 25
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "d4b81f37", operation: pay order, inputs: {order: "@place_order_case_orders"}}
    - {caller: "warehouse", operation: pick order, inputs: {order: "@place_order_case_orders"}}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 26
  caller: ""
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 27
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "d4b81f37", operation: cancel order, inputs: {order: "@place_order_case_orders"}}
  request: {unit: "@add_unit_case_on_shelf"}
  changes:
    - {type: order, change: created, record: {stage: ordered}}
- case: 28
  cr: 1
  caller: "d4b81f37"
  given: []
  request: {}
  changes:
    - {type: customer, change: created, record: {stage: joined}}
- case: 29
  cr: 1
  caller: "d4b81f37"
  given:
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
  request: {}
  changes: []
- case: 30
  cr: 1
  caller: ""
  given: []
  request: {}
  changes: []
- case: 31
  cr: 1
  caller: "shopkeeper"
  given: []
  request: {}
  changes: []
- case: 32
  cr: 1
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
  request: {unit: "@add_unit_case_on_shelf"}
  changes: []
- case: 33
  cr: 1
  caller: "7a90c2ee"
  given: []
  request: {}
  changes:
    - {type: customer, change: created, record: {stage: joined}}
- case: 34
  cr: 1
  caller: "7a90c2ee"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "7a90c2ee", operation: join shop, inputs: {}}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 35
  cr: 1
  caller: "7a90c2ee"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "7a90c2ee", operation: join shop, inputs: {}}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 36
  cr: 1
  caller: "7a90c2ee"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 37
  cr: 1
  caller: "7a90c2ee"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 38
  cr: 1
  caller: "shopkeeper"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
  request: {order: "@place_order_case_orders"}
  changes:
    - {type: order, change: removed}
- case: 39
  cr: 1
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
  request: {order: "@place_order_case_orders"}
  changes: []
- case: 40
  cr: 1
  caller: "warehouse"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}, as: place_order_case_orders}
    - {caller: "d4b81f37", operation: pay order, inputs: {order: "@place_order_case_orders"}}
  request: {stage: "paid"}
  changes: []
- case: 41
  cr: 1
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}}
  request: {stage: ""}
  changes: []
- case: 42
  cr: 1
  caller: "d4b81f37"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}}
  request: {stage: ""}
  changes: []
- case: 43
  cr: 1
  caller: "7a90c2ee"
  given:
    - {caller: "shopkeeper", operation: add item, inputs: {title: "Teapot", price: "2400"}, as: add_item_case_lists}
    - {caller: "shopkeeper", operation: add unit, inputs: {item: "@add_item_case_lists", barcode: "T-001"}, as: add_unit_case_on_shelf}
    - {caller: "d4b81f37", operation: join shop, inputs: {}}
    - {caller: "d4b81f37", operation: place order, inputs: {unit: "@add_unit_case_on_shelf"}}
  request: {stage: ""}
  changes: []
```

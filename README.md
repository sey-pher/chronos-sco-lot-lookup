# SCO Lot Lookup

Find the first inventory lot that can ship for a product at a given site. The query reads `SC_Data.ProductInventory` and returns a lot ID and quantity. It selects positive whole units of `EACH` with more than 21 days of shelf life on the supplied date. Ties on expiry are resolved by lot ID.

## Install the component

Use InterSystems Supply Chain Orchestrator Community Edition 2026.1-1.7.3 with its `SC` namespace and inventory schema. To retrieve a lot, the table must already contain inventory. This package supplies one ObjectScript class.

1. Have the instance administrator set up [InterSystems Package Manager 0.10.11](https://github.com/intersystems/ipm) in `%SYS`. On a fresh instance, load its official installer XML in a `%SYS` terminal and check the returned status before continuing. Enable IPM in `SC` from that terminal if it is not already mapped.

   ```objectscript
   zpm "enable -map -namespaces SC"
   ```

2. Switch to `SC`. Once version 0.1.0 is available in the community registry, install it and verify the version in the list.

   ```objectscript
   zn "SC"
   zpm "install chronos-sco-lot-lookup 0.1.0"
   zpm "list"
   ```

## Look up a lot

In the same namespace, pass the product, site and date to evaluate.

```objectscript
write ##class(Chronos.SCO.Toolkit.LotLookup).Next("PART004","LOC-WARE-001","2026-12-11").%ToJSON(),!
```

An eligible lot returns a `lot` object with a string `id` and numeric `quantity`. If no row qualifies, the result is `{"lot":null}`. The example uses a fixed date so the shelf-life cutoff stays reproducible. Supply today's date for a current lookup.

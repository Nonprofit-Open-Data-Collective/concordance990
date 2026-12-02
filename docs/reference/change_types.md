# Change types

`add` and `remove` with `field = "*"` create or delete a row; an `add`
row holds the new row's non-empty cells as a JSON object in `new_value`
(fix 30 on; earlier rows are followed by one `add` row per cell);
`add_column` / `remove_column` change a table's columns; every other
type is a cell edit, named for what it does.

## Usage

``` r
change_types
```

## Format

An object of class `character` of length 15.

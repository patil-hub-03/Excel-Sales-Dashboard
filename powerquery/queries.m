// Create each block as its own Blank Query (Advanced Editor). Edit the folder path first.

// Query name: Sales  (imports 3 files, appends, cleans, merges)
let
  Files = Folder.Files("C:\W1L2\data"),
  Monthly = Table.SelectRows(Files, each Text.StartsWith([Name], "sales_2026_")),
  Tables = List.Transform(Monthly[Content], each Table.PromoteHeaders(Csv.Document(_, [Delimiter=",", Encoding=65001]))),
  Appended = Table.Combine(Tables),
  Blanks = Table.ReplaceValue(Appended, "", null, Replacer.ReplaceValue, Table.ColumnNames(Appended)),
  Typed = Table.TransformColumnTypes(Blanks, {{"OrderDate", type date}, {"Quantity", Int64.Type}, {"UnitPrice", type number}, {"Discount", type number}, {"Sales", type number}}, "en-US"),
  Unique = Table.Distinct(Typed),
  Filled = Table.ReplaceValue(Table.ReplaceValue(Unique, null, 0, Replacer.ReplaceValue, {"Discount"}), null, "Unknown", Replacer.ReplaceValue, {"Region"}),
  Fixed = Table.AddColumn(Filled, "NetSales", each if [Sales] = null then [Quantity] * [UnitPrice] * (1 - [Discount]) else [Sales], type number),
  Merged = Table.NestedJoin(Fixed, {"ProductID"}, Products, {"ProductID"}, "P", JoinKind.LeftOuter),
  Expanded = Table.ExpandTableColumn(Merged, "P", {"UnitCost"}),
  Profit = Table.AddColumn(Expanded, "Profit", each [NetSales] - [Quantity] * [UnitCost], type number)
in Profit

// Query name: Products
let
  Source = Table.PromoteHeaders(Csv.Document(File.Contents("C:\W1L2\data\product_master.csv"), [Delimiter=","])),
  Typed = Table.TransformColumnTypes(Source, {{"UnitPrice", type number}, {"UnitCost", type number}}, "en-US")
in Typed

// Query name: Targets  (Unpivot)
let
  Source = Table.PromoteHeaders(Csv.Document(File.Contents("C:\W1L2\data\targets_wide.csv"), [Delimiter=","])),
  Unpivoted = Table.UnpivotOtherColumns(Source, {"Region"}, "Month", "Target"),
  Typed = Table.TransformColumnTypes(Unpivoted, {{"Target", type number}})
in Typed

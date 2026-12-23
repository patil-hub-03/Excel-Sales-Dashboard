# W1 L2: Advanced Pandas, Power Query, Power Pivot and Sales MIS Dashboard
Author: Raj Patil. All data is synthetic practice data (Jan to Mar 2026).

## Contents
- `sales_analysis.ipynb`: Pandas tasks, 5 business questions, reconciliation
- `data/`: 3 monthly files, combined raw CSV, clean CSV, products, targets
- `excel/Sales_MIS_Dashboard.xlsx`: formula-based dashboard and reconciliation
- `powerquery/queries.m`: Power Query code

## Finish in Excel (Windows desktop)
1. Copy the project to `C:\W1L2` and open the workbook.
2. Data > Get Data > From Other Sources > Blank Query > Advanced Editor. Paste each query from `queries.m` and name it Products, Sales, Targets. If Excel shows a privacy (Formula.Firewall) error, set Query Options > Privacy to ignore privacy levels for this file.
3. For each: Close & Load To > Only Create Connection + Add to Data Model.
4. Power Pivot > Manage > Diagram View: drag Sales[ProductID] to Products[ProductID].
5. Add measures in the Sales table:
   - `Total Sales := SUM(Sales[NetSales])`
   - `Total Profit := SUM(Sales[Profit])`
   - `Margin % := DIVIDE([Total Profit], [Total Sales])`
   - `Order Count := DISTINCTCOUNT(Sales[OrderID])`
6. Insert > PivotTable > From Data Model: Products[Category] in rows, the measures in values. Totals should match the Reconciliation sheet.
7. Data > Refresh All reloads the queries after files change. The Dashboard sheet reads the static Sales sheet, so it does not change on refresh.

## Push to GitHub
    git init
    git add .
    git commit -m "W1 L2: Pandas, Power Query and Sales MIS dashboard"
    git branch -M main
    git remote add origin https://github.com/<username>/<repo>.git
    git push -u origin main

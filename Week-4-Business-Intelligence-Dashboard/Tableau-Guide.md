# Tableau build guide

## KPI sheets
Create four sheets. Drag Sales, Profit, Order_ID and Customer_ID respectively to Text on the Marks card. Use SUM for Sales and Profit and Count (Distinct) for the IDs.

## Charts
- Monthly sales: MONTH(Order_Date) on Columns (continuous), SUM(Sales) on Rows; use a line mark.
- Regional sales: Region on Rows, SUM(Sales) on Columns; use bars.
- Category sales: Category on Rows, SUM(Sales) on Columns.
- Segment analysis: Segment on Rows, SUM(Profit) on Columns.
- Add Region, Segment, Category and Order_Date filters; show filters and apply to relevant worksheets using the filter menu.

## Finish
Create a dashboard, add sheets and arrange the KPI cards at the top. Test filters. Publish to Tableau Public, then add the workbook (if available), screenshot and dashboard link to the repository. Tableau Public publishes data publicly; use only the synthetic dataset provided here.

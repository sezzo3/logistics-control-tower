// Sample-data demo query — recreation of the method, not client data.
let
    Source = Excel.CurrentWorkbook(){[Name="USARaw"]}[Content],
    // Normalise state case so "tx" and "TX" group together
    State = Table.TransformColumns(Source,
        {{"state_raw", each Text.Upper(Text.Trim(_)), type text}}),
    Deduped = Table.Distinct(State, {"vehicle"}),
    // Parse text times like "7.5h" / " 8.0 hrs " into numbers; blanks stay null
    Planned = Table.AddColumn(Deduped, "Planned hrs",
        each Number.FromText(Text.Select([planned_raw], {"0".."9", "."})), type number),
    Actual = Table.AddColumn(Planned, "Actual hrs",
        each if [actual_raw] = "" or [actual_raw] = null then null
             else Number.FromText(Text.Select([actual_raw], {"0".."9", "."})), type number),
    Variance = Table.AddColumn(Actual, "Variance hrs",
        each if [Actual hrs] = null then null else [Actual hrs] - [Planned hrs], type number),
    // Stated late rule: >=1h over plan = Late; >0.25h = Watch
    Status = Table.AddColumn(Variance, "Status",
        each if [Variance hrs] = null then "No actual time"
             else if [Variance hrs] >= 1 then "Late"
             else if [Variance hrs] > 0.25 then "Watch" else "On time", type text),
    Sorted = Table.Sort(Status, {{"state_raw", Order.Ascending}, {"Variance hrs", Order.Descending}})
in
    Sorted

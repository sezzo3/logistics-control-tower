// Sample-data demo query — recreation of the method, not client data.
let
    Source = Excel.CurrentWorkbook(){[Name="EURaw"]}[Content],
    Typed = Table.TransformColumnTypes(Source,
        {{"vehicle", type text}, {"plate", type text},
         {"route", type text}, {"status_raw", type text},
         {"eta_raw", type text}, {"checkpoint", type text}}),
    Trimmed = Table.TransformColumns(Typed, {
        {"plate", each Text.Upper(Text.Replace(Text.Trim(_), " ", "")), type text},
        {"status_raw", each Text.Proper(Text.Trim(_)), type text}}),
    Deduped = Table.Distinct(Trimmed, {"vehicle"}),
    EtaDate = Table.AddColumn(Deduped, "ETA",
        each if [eta_raw] = "" or [eta_raw] = null then null
             else Date.FromText([eta_raw], [Format="dd/MM/yyyy"]), type date),
    Risk = Table.AddColumn(EtaDate, "Risk flag",
        each if [status_raw] = "Delayed" or [status_raw] = "No Update" then "At risk"
             else if [status_raw] = "At Customs" then "Watch" else "OK", type text),
    EtaFlag = Table.AddColumn(Risk, "ETA flag",
        each if [ETA] = null then "MISSING ETA" else "OK", type text),
    Sorted = Table.Sort(EtaFlag, {{"Risk flag", Order.Ascending}, {"ETA", Order.Ascending}})
in
    Sorted

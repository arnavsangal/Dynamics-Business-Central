codeunit 60301 "Import Excel Data"
{
    procedure ImportExcelData(
        var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        FileName: Text;
        InStr: InStream;
        SheetName: Text
    )
    begin
        UploadIntoStream(
            'Upload Your Excel',
            '',
            'Excel Files (*.xlsx)|*.xlsx',
            FileName,
            InStr
        );
        SheetName := TempExcelBuffer.SelectSheetsNameStream(InStr);
        TempExcelBuffer.OpenBookStream(InStr, SheetName);
        TempExcelBuffer.ReadSheet();


    end;

    procedure MappingToSalesStaging(
    var
    TempExcelBuffer: Record "Excel Buffer" temporary
    )
    var
        StgSalesTable: Record "Sales Staging Table";
        Row: Integer;
    begin
        Row := 2;
        while TempExcelBuffer.Get(Row, 2) do begin
            Clear(StgSalesTable);
            StgSalesTable.Init();
            // If TempExcelBuffer.Get(Row, 1) then
            //     Evaluate(StgSalesTable."No.", TempExcelBuffer."Cell Value as Text");

            If TempExcelBuffer.Get(Row, 2) then
                StgSalesTable."Sell-to Customer No." := TempExcelBuffer."Cell Value as Text";// "Cell Value as Text" is a field from table 370 Excel buffer

            If TempExcelBuffer.Get(Row, 3) then
                Evaluate(StgSalesTable."Posting Date", TempExcelBuffer."Cell Value as Text"); // used Evaluate as Data Type was different

            If TempExcelBuffer.Get(Row, 4) then
                StgSalesTable."Location Code" := TempExcelBuffer."Cell Value as Text";

            If TempExcelBuffer.Get(Row, 5) then
                Evaluate(StgSalesTable."Type", TempExcelBuffer."Cell Value as Text");

            If TempExcelBuffer.Get(Row, 6) then
                StgSalesTable."Type No." := TempExcelBuffer."Cell Value as Text";

            If TempExcelBuffer.Get(Row, 7) then
                Evaluate(StgSalesTable."Quantity", TempExcelBuffer."Cell Value as Text");

            If TempExcelBuffer.Get(Row, 8) then
                Evaluate(StgSalesTable."Unit Price", TempExcelBuffer."Cell Value as Text");

            If TempExcelBuffer.Get(Row, 9) then
                StgSalesTable."Line Location Code" := TempExcelBuffer."Cell Value as Text";

            StgSalesTable.Insert();
            Row += 1;
        end;
    end;
}
codeunit 50101 "Excel Importer Mgt1"
{
    procedure ImportExcel()
    var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        FileName: Text;
        UploadInStream: InStream;
        SheetName: Text[250];
    begin
        if not UploadIntoStream(
            'Upload Purchase Order Excel',
            '',
            'Excel Files (*.xlsx)|*.xlsx',
            FileName,
            UploadInStream)
        then
            exit;

        SheetName := TempExcelBuffer.SelectSheetsNameStream(UploadInStream);

        if SheetName = '' then
            Error('No worksheet selected.');

        TempExcelBuffer.OpenBookStream(UploadInStream, SheetName);
        TempExcelBuffer.ReadSheet();
        TempExcelBuffer.CloseBook();

        MappingToStaging(TempExcelBuffer);

        Message('Excel data imported successfully.');
    end;

    local procedure MappingToStaging(var TempExcelBuffer: Record "Excel Buffer" temporary)
    var
        StagingTable: Record "Gen Jnl Import Staging";
        CellText: Text;
        RowNo: Integer;
    begin
        RowNo := 2; // Skip Header

        while TempExcelBuffer.Get(RowNo, 1) do begin
            Clear(StagingTable);
            StagingTable.Init();

            // Tx Date
            if TempExcelBuffer.Get(RowNo, 1) then begin
                CellText := TempExcelBuffer."Cell Value as Text";
                Evaluate(StagingTable."Tx Date", CellText);
            end;

            // Description
            if TempExcelBuffer.Get(RowNo, 2) then
                StagingTable.Description :=
                    CopyStr(
                        TempExcelBuffer."Cell Value as Text",
                        1,
                        MaxStrLen(StagingTable.Description));

            // Reference
            if TempExcelBuffer.Get(RowNo, 3) then
                StagingTable.Reference :=
                    CopyStr(
                        TempExcelBuffer."Cell Value as Text",
                        1,
                        MaxStrLen(StagingTable.Reference));

            // Amount
            if TempExcelBuffer.Get(RowNo, 4) then begin
                CellText := TempExcelBuffer."Cell Value as Text";
                Evaluate(StagingTable.Amount, CellText);
            end;

            // Use Tax
            if TempExcelBuffer.Get(RowNo, 5) then begin
                CellText := TempExcelBuffer."Cell Value as Text";
                Evaluate(StagingTable."Use Tax", CellText);
            end;

            // Tax Type
            if TempExcelBuffer.Get(RowNo, 6) then
                StagingTable."Tax Type" :=
                    CopyStr(
                        TempExcelBuffer."Cell Value as Text",
                        1,
                        MaxStrLen(StagingTable."Tax Type"));

            // Tax Account
            if TempExcelBuffer.Get(RowNo, 7) then
                StagingTable."Tax Account" :=
                    CopyStr(
                        TempExcelBuffer."Cell Value as Text",
                        1,
                        MaxStrLen(StagingTable."Tax Account"));

            // Tax Amount
            if TempExcelBuffer.Get(RowNo, 8) then begin
                CellText := TempExcelBuffer."Cell Value as Text";
                Evaluate(StagingTable."Tax Amount", CellText);
            end;

            // Project
            if TempExcelBuffer.Get(RowNo, 9) then
                StagingTable.Project :=
                    CopyStr(
                        TempExcelBuffer."Cell Value as Text",
                        1,
                        MaxStrLen(StagingTable.Project));

            // Account
            if TempExcelBuffer.Get(RowNo, 10) then
                StagingTable.Account :=
                    CopyStr(
                        TempExcelBuffer."Cell Value as Text",
                        1,
                        MaxStrLen(StagingTable.Account));

            // Is Debit
            if TempExcelBuffer.Get(RowNo, 11) then begin
                CellText := UpperCase(DelChr(TempExcelBuffer."Cell Value as Text", '=', ' '));

                case CellText of
                    'Y', 'YES', 'TRUE':
                        StagingTable."Is Debit" := true;

                    'N', 'NO', 'FALSE':
                        StagingTable."Is Debit" := false;

                    else
                        Error(
                            'Invalid IsDebit value "%1" in Excel row %2. Use Y or N.',
                            CellText,
                            RowNo);
                end;
            end;

            if TempExcelBuffer.Get(RowNo, 12) then begin
                CellText := TempExcelBuffer."Cell Value as Text";
                Evaluate(StagingTable."Document Type", CellText);
            end;

            // Skip Completely Blank Rows
            if (StagingTable.Description = '') and
               (StagingTable.Amount = 0) and
               (StagingTable.Account = '')
            then begin
                RowNo += 1;
                continue;
            end;


            StagingTable.Status := StagingTable.Status::New;
            StagingTable."Error Message" := '';
            StagingTable."Imported On" := CurrentDateTime;
            StagingTable."Imported By" := UserId;

            StagingTable.Insert(true);

            RowNo += 1;
        end;
    end;
}
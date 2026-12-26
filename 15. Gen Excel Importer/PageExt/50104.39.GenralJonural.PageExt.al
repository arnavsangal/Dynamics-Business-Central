pageextension 50104 "Gen. Jrl. Page Ext" extends "General Journal"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        addafter(Page)
        {
            action("Import Validate Create Journal")
            {
                ApplicationArea = All;
                Caption = 'Import, Validate & Create Journal';
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Imports the Excel file, validates the staging records, and creates general journal lines for valid records.';

                trigger OnAction()
                var
                    ExcelImporterMgt: Codeunit "Excel Importer Mgt1";
                    ValidateGenJnlStaging: Codeunit "Validate Gen Jnl Staging";
                    CreateGenJnlFromStaging: Codeunit "Create Gen Jnl From Staging";
                    StagingTable: Record "Gen Jnl Import Staging";
                    ImportedBy: Code[50];
                    ImportDateTime: DateTime;
                    ValidCount: Integer;
                    ErrorCount: Integer;
                    CreatedCount: Integer;
                    JournalTemplateName: Code[10];
                    JournalBatchName: Code[10];
                begin

                    JournalTemplateName := 'GENERAL';
                    JournalBatchName := 'DEFAULT';

                    ImportDateTime := CurrentDateTime;
                    ImportedBy := CopyStr(UserId, 1, MaxStrLen(ImportedBy));

                    // Step 1: Import Excel into staging
                    ExcelImporterMgt.ImportExcel();

                    // Step 2: Validate only records imported in this run
                    StagingTable.Reset();
                    StagingTable.SetRange("Imported By", ImportedBy);
                    StagingTable.SetFilter(
                        "Imported On",
                        '>=%1',
                        ImportDateTime);

                    if not StagingTable.FindSet(true) then
                        Error('No staging records were imported.');

                    repeat
                        if StagingTable.Status = StagingTable.Status::New then begin
                            Clear(StagingTable."Error Message");

                            if ValidateGenJnlStaging.ValidateStagingData(StagingTable) then begin
                                StagingTable.Status := StagingTable.Status::Validated;
                                ValidCount += 1;
                            end else begin
                                StagingTable.Status := StagingTable.Status::Error;
                                ErrorCount += 1;
                            end;

                            StagingTable.Modify(true);
                        end;
                    until StagingTable.Next() = 0;

                    // Step 3: Create journal lines only for validated records
                    if ValidCount > 0 then
                        CreatedCount :=
                            CreateGenJnlFromStaging.CreateJournalLines(
                                JournalTemplateName,
                                JournalBatchName,
                                ImportedBy,
                                ImportDateTime);

                    CurrPage.Update(false);

                    Message(
                        'Import processing completed.\' +
                        'Valid records: %1\' +
                        'Error records: %2\' +
                        'Journal lines created: %3\' +
                        'Journal Template: %4\' +
                        'Journal Batch: %5',
                        ValidCount,
                        ErrorCount,
                        CreatedCount,
                        JournalTemplateName,
                        JournalBatchName);
                end;
            }
        }
    }

    var
        myInt: Integer;
}
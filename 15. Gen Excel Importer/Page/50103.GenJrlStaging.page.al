page 50103 "Gen Jnl Import Staging"
{
    PageType = Worksheet;
    ApplicationArea = All;
    UsageCategory = Tasks;
    SourceTable = "Gen Jnl Import Staging";
    Caption = 'Gen Journal Import Staging';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Tx Date"; Rec."Tx Date")
                {
                    ApplicationArea = All;
                }

                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                }

                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }

                field(Reference; Rec.Reference)
                {
                    ApplicationArea = All;
                }

                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }

                field("Is Debit"; Rec."Is Debit")
                {
                    ApplicationArea = All;
                }

                field("Use Tax"; Rec."Use Tax")
                {
                    ApplicationArea = All;
                }

                field("Tax Type"; Rec."Tax Type")
                {
                    ApplicationArea = All;
                }

                field("Tax Account"; Rec."Tax Account")
                {
                    ApplicationArea = All;
                }

                field("Tax Amount"; Rec."Tax Amount")
                {
                    ApplicationArea = All;
                }

                field(Project; Rec.Project)
                {
                    ApplicationArea = All;
                }

                field(Account; Rec.Account)
                {
                    ApplicationArea = All;
                }

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = Unfavorable;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ImportExcel)
            {
                Caption = 'Import Excel';
                ApplicationArea = All;
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                // Excel Import Logic
                var
                    ExcelImporterMgt: Codeunit "Excel Importer Mgt1";
                begin
                    ExcelImporterMgt.ImportExcel();
                    CurrPage.Update(false);
                end;
            }

            action(ValidateStaging)
            {
                Caption = 'Validate Excel';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    StagingTable: Record "Gen Jnl Import Staging";
                    ValidateGenJnlStaging: Codeunit "Validate Gen Jnl Staging";
                    ValidCount: Integer;
                    ErrorCount: Integer;
                begin
                    StagingTable.SetRange(Status, StagingTable.Status::New);
                    if not StagingTable.FindSet(true) then
                        Error('No staging records were imported.');

                    repeat
                        Clear(StagingTable."Error Message");

                        if ValidateGenJnlStaging.ValidateStagingData(StagingTable) then begin
                            StagingTable.Status := StagingTable.Status::Validated;
                            ValidCount += 1;
                        end else begin
                            StagingTable.Status := StagingTable.Status::Error;
                            ErrorCount += 1;
                        end;

                        StagingTable.Modify(true);
                    until StagingTable.Next() = 0;

                    Message(
                        'Import processing completed.\' +
                        'Valid records: %1\' +
                        'Error records: %2\',
                        ValidCount,
                        ErrorCount);
                    CurrPage.Update(false);
                end;
            }
            action(CreateJournlLines)
            {
                Caption = 'Create Gen. Journl Lines';
                ApplicationArea = All;
                Image = Create;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    StagingTable: Record "Gen Jnl Import Staging";
                    CreatedCount: Integer;
                    CreateGenJnlFromStaging: Codeunit "Create Gen Jnl From Staging";
                begin
                    StagingTable.SetRange(Status, StagingTable.Status::Validated);

                    if not StagingTable.FindFirst() then
                        Error('No validated records exist.');

                    CreatedCount :=
                        CreateGenJnlFromStaging.CreateJournalLines(
                            'GENERAL',
                            'DEFAULT',
                            StagingTable."Imported By",
                            StagingTable."Imported On");

                    Message('%1 journal lines created.', CreatedCount);
                    CurrPage.Update(true);
                end;
            }

            action(ClearStaging)
            {
                Caption = 'Clear Staging';
                ApplicationArea = All;
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.DeleteAll();
                end;
            }
        }
    }
}
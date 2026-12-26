codeunit 50103 "Create Gen Jnl From Staging"
{
    procedure CreateJournalLines(JournalTemplateName: Code[10]; JournalBatchName: Code[10]; ImportedBy: Code[50]; ImportDateTime: DateTime): Integer
    var
        StagingTable: Record "Gen Jnl Import Staging";
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlBatch: Record "Gen. Journal Batch";
        CreatedCount: Integer;
        NextLineNo: Integer;
    begin
        // Validate that the selected journal batch exists.
        if not GenJnlBatch.Get(JournalTemplateName, JournalBatchName) then
            Error('General Journal Batch %1 does not exist under template %2.', JournalBatchName, JournalTemplateName);

        NextLineNo := GetNextLineNo(JournalTemplateName, JournalBatchName);

        StagingTable.Reset();
        StagingTable.SetRange(Status, StagingTable.Status::Validated);
        StagingTable.SetRange("Imported By", ImportedBy);
        StagingTable.SetFilter("Imported On", '>=%1', ImportDateTime);

        if not StagingTable.FindSet(true) then
            exit(0);

        repeat
            ClearLastError();

            if TryCreateJournalLine(GenJnlLine, StagingTable, JournalTemplateName, JournalBatchName, NextLineNo) then begin
                StagingTable.Status := StagingTable.Status::Processed;

                StagingTable."Error Message" := '';

                StagingTable."Gen. Journal Line No." := GenJnlLine."Line No.";

                StagingTable.Modify(true);

                CreatedCount += 1;
                NextLineNo += 10000;
            end else begin
                StagingTable.Status := StagingTable.Status::Error;

                StagingTable."Error Message" := CopyStr(GetLastErrorText(), 1, MaxStrLen(StagingTable."Error Message"));

                StagingTable.Modify(true);
            end;
        until StagingTable.Next() = 0;

        exit(CreatedCount);
    end;

    //[TryFunction]
    local procedure TryCreateJournalLine(var GenJnlLine: Record "Gen. Journal Line"; StagingTable: Record "Gen Jnl Import Staging"; JournalTemplateName: Code[10]; JournalBatchName: Code[10]; LineNo: Integer): Boolean
    var
        JournalAmount: Decimal;
    begin
        Clear(GenJnlLine);
        GenJnlLine.Init();

        GenJnlLine.Validate("Journal Template Name", JournalTemplateName);

        GenJnlLine.Validate("Journal Batch Name", JournalBatchName);

        GenJnlLine.Validate("Line No.", LineNo);

        GenJnlLine.Validate("Posting Date", StagingTable."Tx Date");

        GenJnlLine.Validate("Document Date", StagingTable."Tx Date");

        Evaluate(GenJnlLine."Document Type", StagingTable."Document Type");
        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type");

        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::"G/L Account");

        GenJnlLine.Validate("Account No.", StagingTable.Account);

        // Validate Account No. before assigning imported description,
        // because Account No. validation may insert the G/L Account name.
        GenJnlLine.Validate(Description, StagingTable.Description);

        // Reference is mapped to External Document No.
        GenJnlLine.Validate("Document No.", CopyStr(StagingTable.Reference, 1, MaxStrLen(GenJnlLine."Document No.")));

        if StagingTable.Project <> '' then
            GenJnlLine.Validate("Shortcut Dimension 1 Code", StagingTable.Project);

        JournalAmount := StagingTable.Amount;

        if StagingTable."Is Debit" then
            GenJnlLine.Validate("Debit Amount", JournalAmount)
        else
            GenJnlLine.Validate("Credit Amount", JournalAmount);


        ApplyTaxFields(GenJnlLine, StagingTable);

        GenJnlLine.Insert(true);
        exit(true);
    end;

    local procedure ApplyTaxFields(var GenJnlLine: Record "Gen. Journal Line"; StagingTable: Record "Gen Jnl Import Staging")
    begin
        if not StagingTable."Use Tax" then
            exit;

        // In standard Table 81, Use Tax requires
        // Gen. Posting Type = Purchase.
        GenJnlLine.Validate("Gen. Posting Type", GenJnlLine."Gen. Posting Type"::Purchase);

        // Assumption:
        // Excel TaxType contains the standard Tax Group Code.
        if StagingTable."Tax Type" <> '' then
            GenJnlLine.Validate("Tax Group Code", StagingTable."Tax Type");

        GenJnlLine.Validate("Use Tax", true);
    end;

    local procedure GetNextLineNo(JournalTemplateName: Code[10]; JournalBatchName: Code[10]): Integer
    var
        GenJnlLine: Record "Gen. Journal Line";
    begin
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", JournalTemplateName);
        GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);

        if GenJnlLine.FindLast() then
            exit(GenJnlLine."Line No." + 10000);

        exit(10000);
    end;
}
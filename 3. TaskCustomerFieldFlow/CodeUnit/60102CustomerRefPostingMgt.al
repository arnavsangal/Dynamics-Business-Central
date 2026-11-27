codeunit 60102 "Customer Ref. Posting Mgt."
{
    [EventSubscriber(ObjectType::Table,
    DataBase::"Gen. Journal Line",
    'OnAfterCopyGenJnlLineFromSalesHeader',
    '',
    false,
    false)]
    local procedure AfterCopyFromSalesHeaderToGenJnlLine(
        SalesHeader: Record "Sales Header";
        var GenJournalLine: Record "Gen. Journal Line"
    )
    begin
        GenJournalLine."Reference No." := SalesHeader."Reference No.";
    end;

    [EventSubscriber(
        ObjectType::Table,
        DataBase::"Cust. Ledger Entry",
        'OnAfterCopyCustLedgerEntryFromGenJnlLine',
        '',
        false,
        false
    )]
    local procedure AfterCopyFromGenJnlLineToCustLedgerEntry(
        GenJournalLine: Record "Gen. Journal Line";
        var CustLedgerEntry: Record "Cust. Ledger Entry"
    )
    begin
        CustLedgerEntry."Reference No." := GenJournalLine."Reference No.";
    end;
}

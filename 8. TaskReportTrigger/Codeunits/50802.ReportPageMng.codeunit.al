codeunit 50802 "Purch. Report Management"
{
    procedure CalculateRemainingLine(
        PurchaseHeader: Record "Purchase Header";
        var PrintedLines: Integer;
        var RemainingLines: Integer;
        var PageBreakLineNo: Integer;
        var ForceLastLineToNewPage: Boolean
    )
    var
        PurchaseLine: Record "Purchase Line";
        TotalCapacity: Integer;
    begin

        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");

        if PurchaseLine.FindSet() then
            repeat
                PrintedLines += 1;
            until PurchaseLine.Next() = 0;

        TotalCapacity := 21;
        while TotalCapacity < PrintedLines do
            TotalCapacity += 27;

        RemainingLines := TotalCapacity - PrintedLines;

        ForceLastLineToNewPage := false;
        PageBreakLineNo := 0;

        if RemainingLines >= 21 then begin
            ForceLastLineToNewPage := true;
            PageBreakLineNo := PrintedLines - 1;

            RemainingLines -= 1;
        end;
    end;
}
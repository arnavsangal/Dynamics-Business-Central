codeunit 60202 "Report Page Management"
{
    procedure CalculateRemainingLine(
        SalesHeader: Record "Sales Header";
        var PrintedLines: Integer;
        var RemainingLines: Integer;
        var PageBreakLineNo: Integer;
        var ForceLastLineToNewPage: Boolean
    )
    var
        SalesLine: Record "Sales Line";
        TotalCapacity: Integer;
    begin

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");

        if SalesLine.FindSet() then
            repeat
                PrintedLines += 1;
            until SalesLine.Next() = 0;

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
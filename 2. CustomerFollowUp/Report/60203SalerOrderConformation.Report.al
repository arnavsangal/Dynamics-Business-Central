report 60203 SalesOrderReport
{
    Caption = 'Sales Order Report';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = SalesOrderReportLayout;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            RequestFilterFields = "No.";

            column(SellerName; SellerInfo."Name") { }
            column(SellerAddress; SellerInfo.Address) { }
            column(SellerCity; SellerInfo.City) { }
            column(SellerCode; SellerInfo."Post Code") { }
            column(SellerCountryCode; SellerInfo."Country/Region Code") { }
            column(SellerPhone; SellerInfo."Phone No.") { }
            column(SellerEmail; SellerInfo."E-Mail") { }
            column(SellerABN; SellerInfo.ABN) { }

            column(DocumentNo; "No.") { }

            column(BuyerNo; "Bill-to Customer No.") { }
            column(BuyerName; "Bill-to Name") { }
            column(BuyerAddress; "Bill-to Address") { }
            column(BuyerCity; "Bill-to City") { }
            column(BuyerPostCode; "Bill-to Post Code") { }
            column(BuyerCountryCode; "Bill-to Country/Region Code") { }

            dataitem("Sales Line"; "Sales Line")
            {
                DataItemLink =
                    "Document No." = field("No."),
                    "Document Type" = field("Document Type");

                column(Description; Description) { }
                column(Qty; Quantity) { }
                column(UnitPriceExtGST; "Unit Price") { }
                column(UOM; "Unit of Measure") { }
                column(TotalExtGST; Amount) { }
                column(GSTPercentage; "VAT %") { }
                column(TotalIncGST; "Amount Including VAT") { }

                column(InsertBlankLine; InsertBlankLine) { }

                trigger OnPreDataItem()
                begin
                    CurrentLineNo := 0;
                end;

                trigger OnAfterGetRecord()
                begin
                    CurrentLineNo += 1;

                    if ForceLastLineToNewPage and
                       (CurrentLineNo = PageBreakLineNo)
                    then
                        InsertBlankLine := true
                    else
                        InsertBlankLine := false;
                    // if CurrentLineNo = 5 then
                    //     PageBreakAfterLine := true;
                end;
            }

            dataitem(BlankRepeater; Integer)
            {
                column(Blank; Number)
                {
                }

                trigger OnPreDataItem()
                begin
                    if RemainingLines <= 0 then
                        CurrReport.Break();

                    SetRange(Number, 1, RemainingLines);
                end;
            }

            trigger OnAfterGetRecord()
            var
                ReportPageMgt: Codeunit "Report Page Management";
            begin
                ReportPageMgt.CalculateRemainingLine(
                    "Sales Header",
                    PrintedLines,
                    RemainingLines,
                    PageBreakLineNo,
                    ForceLastLineToNewPage);
            end;
        }
    }

    rendering
    {
        layout(SalesOrderReportLayout)
        {
            Caption = 'Sales Order Report Layout';
            Type = RDLC;
            LayoutFile = 'ReportLayout/SalesOrderReport.RDLC';
        }
    }

    trigger OnPreReport()
    begin
        SellerInfo.Get();
    end;

    var
        SellerInfo: Record "Company Information";
        PrintedLines: Integer;
        RemainingLines: Integer;
        CurrentLineNo: Integer;
        InsertBlankLine: Boolean;
        ForceLastLineToNewPage: Boolean;
        PageBreakLineNo: Integer;
}
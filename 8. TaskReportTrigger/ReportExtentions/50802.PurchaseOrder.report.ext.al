reportextension 50802 "Rept. Ext. Purch. Order" extends "Standard Purchase - Order"
{
    dataset
    {
        add("Purchase Header")
        {
            column(CompanyInfoFax; CompanyInfo."Fax No.")
            {
            }
            column(VenderContact; "Buy-from Contact")
            {

            }
            column(VendorAddressLabel; VendorAddressLabel)
            {

            }
        }
        addlast("Purchase Header")
        {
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

                trigger OnAfterGetRecord()
                var
                    ReportPageMgt: Codeunit "Purch. Report Management";
                begin
                    ReportPageMgt.CalculateRemainingLine(
                        "Purchase Header",
                        PrintedLines,
                        RemainingLines,
                        PageBreakLineNo,
                        ForceLastLineToNewPage);
                end;
            }
        }
    }
    requestpage
    {
    }

    rendering
    {
        layout("Ext_PuschaseOrder_DS.rdlc")
        {
            Type = RDLC;
            LayoutFile = './PurchaseReportDs/Ext_PuschaseOrder_DS.rdlc';
        }
    }

    var
        PrintedLines: Integer;
        RemainingLines: Integer;
        CurrentLineNo: Integer;
        InsertBlankLine: Boolean;
        ForceLastLineToNewPage: Boolean;
        PageBreakLineNo: Integer;

        VendorAddressLabel: Label 'Vendor Address';
}
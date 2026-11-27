report 60202 PurchaseOrderReport
{
    Caption = 'Purchase Order Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = PurchaseOrderReportLayout;
    EnableExternalImages = true;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            RequestFilterFields =
            "No.";
            column(CompanyName; CompanyInformation.Name)
            {

            }
            column(CompanyAddress; CompanyInformation.Address)
            {

            }
            column(CompanyAddress2; CompanyInformation."Address 2")
            {

            }
            column(CompanyPhoneNo; CompanyInformation."Phone No.")
            {

            }
            column(Picture; CompanyInformation.Picture)
            {

            }
            column(DocumentNo; "No.")
            {
            }
            column(Buy_from_Vendor_No_; "Buy-from Vendor No.")
            {

            }
            column(Buy_from_Vendor_Name; "Buy-from Vendor Name")
            {

            }
            column(Pay_to_Address; "Pay-to Address")
            {

            }
            column(Pay_to_Address_2; "Pay-to Address 2")
            {

            }
            column(Pay_to_Contact_No_; "Pay-to Contact No.")
            {

            }
            column(Order_Date; "Order Date")
            {

            }
            column(Pay_to_Vendor_No_; "Pay-to Vendor No.")
            {

            }
            column(Currency_Code; "Currency Code")
            {

            }
            column(Ship_to_Address; "Ship-to Address")
            {

            }
            column(Ship_to_Address_2; "Ship-to Address 2")
            {

            }
            column(Ship_to_City; "Ship-to City")
            {

            }
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink =
                "Document Type" = field("Document Type"),
                "Document No." = field("No.");
                column(ItemNo; "No.")
                {

                }
                column(Item_Category_Code; "Item Category Code")
                {

                }
                column(Description; Description)
                {

                }
                column(Location_Code; "Location Code")
                {

                }
                column(Unit_of_Measure; "Unit of Measure")
                {

                }
                column(Quantity; Quantity)
                {

                }
                column(Unit_Cost; "Unit Cost")
                {

                }
                column(Line_Amount; "Line Amount")
                {

                }
            }
        }
    }
    rendering
    {
        layout(PurchaseOrderReportLayout)
        {
            Caption = 'Purchase order Report Layout';
            Type = RDLC;
            LayoutFile = 'ReportLayout/PurchaseOrderReport.RDLC';

        }
    }

    trigger OnPreReport()
    begin
        CompanyInformation.Get();
        CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";

}
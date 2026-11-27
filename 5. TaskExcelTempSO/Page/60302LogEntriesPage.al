page 60302 "Sales Order Log Entries Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Sales Staging Table";
    Caption = 'Sales Order Log Entries';

    layout
    {
        area(Content)
        {
            repeater(genral)
            {
                field("No."; Rec."No.")//Auto Generated
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")// Sales Header
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Posting Date"; Rec."Posting Date") // Sales Header
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Location Code"; Rec."Location Code") // Sales Header
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Type"; Rec."Type")// Type is a option in Actual data base need to check how to handle it 
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Type No."; Rec."Type No.")
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Quantity"; Rec."Quantity")
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Line Location Code"; Rec."Line Location Code")// Must override the Location Code form header 
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Status"; Rec."Status")// Self Created enum
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnDrillDown()
                    var
                        SalesHeader: Record "Sales Header";
                    begin
                        if SalesHeader.Get(SalesHeader."Document Type"::Order, Rec."Sales Order No.") then
                            Page.Run(Page::"Sales Order", SalesHeader);
                    end;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.SetRange(Status, Rec.Status::Created);
    end;
}
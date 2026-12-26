page 50131 "Credit Appr. Manag. Card Page"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Credit Approval Entry";

    layout
    {
        area(Content)
        {
            group(Gernal)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = all;
                }
                field("Approval No."; Rec."Approval No.")
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                }
                field("Requested DateTime"; Rec."Requested DateTime")
                {
                    ApplicationArea = all;
                }
                field("Approved DateTime"; Rec."Approved DateTime")
                {
                    ApplicationArea = all;
                }
            }
            group("Customer Details")
            {
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = all;
                    trigger OnDrillDown()
                    var
                        Customer: Record Customer;
                    begin
                        if Customer.Get(Rec."Customer No.") then
                            Page.Run(Page::"Customer Card", Customer);
                    end;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = all;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;
                    trigger OnDrillDown()
                    var
                        SalesHeader: Record "Sales Header";
                    begin
                        if SalesHeader.Get(Rec."Document Type", Rec."Document No.") then
                            Page.Run(Page::"Sales Order", SalesHeader);
                    end;
                }
            }
            group("Credit Balance Details")
            {
                field("Requested Amount"; Rec."Requested Amount")
                {
                    ApplicationArea = all;
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                    ApplicationArea = all;
                }
                field("Credit Limit"; Rec."Credit Limit")
                {
                    ApplicationArea = all;
                }
                field("Excess Amount"; Rec."Excess Amount")
                {
                    ApplicationArea = all;
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ApproveCreditRequest)
            {
                Caption = 'Approve Credit Request';
                trigger OnAction()
                var
                    CreditApprManag: Codeunit "Credit Approval Management";
                begin
                    CreditApprManag.ApproveCreditRequest(Rec."Entry No.");
                end;
            }
            action(RejectCreditRequest)
            {
                Caption = 'Reject Credit Request';
                trigger OnAction()
                var
                    CreditApprManag: Codeunit "Credit Approval Management";
                begin
                    CreditApprManag.RejectCreditRequest(Rec."Entry No.");
                end;
            }
        }
    }
}
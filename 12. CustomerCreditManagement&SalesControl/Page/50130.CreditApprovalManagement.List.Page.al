page 50130 "Credit Appr. Manag. List Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Credit Approval Entry";
    CardPageId = "Credit Appr. Manag. Card Page";

    layout
    {
        area(Content)
        {
            repeater(Gernal)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = all;
                }
                field("Approval No."; Rec."Approval No.")
                {
                    ApplicationArea = all;
                }
                field("Customer No."; Rec."Customer No.")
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
                field("Requested Amount"; Rec."Requested Amount")
                {
                    ApplicationArea = all;
                }
                field("Excess Amount"; Rec."Excess Amount")
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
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
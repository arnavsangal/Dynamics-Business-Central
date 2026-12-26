pageextension 50130 "Customer Card Page Ext" extends "Customer Card"
{
    layout
    {
        addafter(General)
        {
            group("Credit Approval Details")
            {
                field("Credit Approval Required"; Rec."Credit Approval Required")
                {
                    ApplicationArea = All;
                }
                field("Credit Approval Status"; Rec."Credit Approval Status")
                {
                    ApplicationArea = All;
                }
                field("Credit Approved By"; Rec."Credit Approved By")
                {
                    ApplicationArea = All;
                }
                field("Credit Approved DateTime"; Rec."Credit Approved DateTime")
                {
                    ApplicationArea = All;
                }
                field("Overdue Invoice Exists"; Rec."Overdue Invoice Exists")
                {
                    ApplicationArea = All;
                }
                field("Pending Credit Requests"; Rec."Pending Credit Requests")
                {
                    ApplicationArea = All;
                }
                field("Last Credit Check DateTime"; Rec."Last Credit Check DateTime")
                {
                    ApplicationArea = All;
                }
                field("Available Credit"; Rec."Available Credit")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
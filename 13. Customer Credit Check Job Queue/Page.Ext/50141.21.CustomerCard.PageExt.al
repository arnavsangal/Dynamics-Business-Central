pageextension 50141 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addafter("Credit Limit (LCY)")
        {
            field("Credit Threshold"; Rec."Credit Threshold")
            {
                Caption = 'Credit Threshold';
                ApplicationArea = All;
            }
        }
    }
}
pageextension 60101 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addafter("Name")
        {
            field("Reference No."; Rec."Reference No.")
            {
                ApplicationArea = All;
            }
        }
    }
}
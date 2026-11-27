pageextension 60108 "Customer Templ. Card Ext" extends "Customer Templ. Card"
{
    layout
    {
        addlast(General)
        {
            field("Reference No."; Rec."Reference No.")
            {
                ApplicationArea = All;
            }
        }
    }
}
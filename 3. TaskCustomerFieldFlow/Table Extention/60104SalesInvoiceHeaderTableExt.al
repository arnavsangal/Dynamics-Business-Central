tableextension 60104 "Sales Invoice Header Table Ext" extends "Sales Invoice Header"
{
    fields
    {
        field(60100; "Reference No."; Text[30])
        {
            Caption = 'Reference No.';
            DataClassification = CustomerContent;
            Editable = False;
        }
    }
}
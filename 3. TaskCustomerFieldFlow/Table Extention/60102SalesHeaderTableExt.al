tableextension 60102 "Sales Header Table Ext" extends "Sales Header"
{
    fields
    {
        field(60100; "Reference No."; Text[30])
        {
            Caption = 'Reference No.';
            DataClassification = CustomerContent;
        }
    }
}
tableextension 60106 "Cust. Ledger Entry Table Ext" extends "Cust. Ledger Entry"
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
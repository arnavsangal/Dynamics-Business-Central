tableextension 60101 "Customer Table Ext" extends "Customer"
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
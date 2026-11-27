tableextension 60105 "Sales Cr.Memo Header Table Ext" extends "Sales Cr.Memo Header"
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
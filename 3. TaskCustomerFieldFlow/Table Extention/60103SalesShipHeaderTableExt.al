tableextension 60103 "Sales Ship Header Table Ext" extends "Sales Shipment Header"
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
table 60301 "Sales Staging Table"
{
    Caption = 'Sales Staging Table';
    DataClassification = ToBeClassified;

    fields
    {
        field(60101; "No."; Integer)//Auto Generated
        {
            Caption = 'No.';
            AutoIncrement = true;
            DataClassification = ToBeClassified;
            Editable = false;

        }
        field(60102; "Sell-to Customer No."; Code[20])// Sales Header
        {
            Caption = 'Sell-to Customer No.';
            DataClassification = ToBeClassified;

        }
        field(60103; "Posting Date"; Date) // Sales Header
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;

        }
        field(60104; "Location Code"; Code[10]) // Sales Header
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;

        }
        field(60105; "Type"; Enum "Line Type")// Type is a option in Actual data base need to check how to handle it 
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;

        }
        field(60106; "Type No."; Code[20])
        {
            Caption = 'Type No.';
            DataClassification = ToBeClassified;

        }
        field(60107; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;

        }
        field(60108; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = ToBeClassified;

        }
        field(60109; "Line Location Code"; Code[10])// Must override the Location Code form header 
        {
            Caption = 'Line Location Code';
            DataClassification = ToBeClassified;

        }
        field(60110; "Status"; Enum "Sales Status")// Self Created enum
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            Editable = false;

        }
        field(60111; "Error"; Text[30])
        {
            Caption = 'Error';
            DataClassification = ToBeClassified;
            Editable = false;

        }
        field(60112; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Sell-to Customer No.")
        {
        }
    }
}
table 50103 "Gen Jnl Import Staging"
{
    Caption = 'Gen Jnl Import Staging';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }

        field(2; "Tx Date"; Date)
        {
            Caption = 'Transaction Date';
        }

        field(3; Description; Text[100])
        {
        }

        field(4; Reference; Code[50])
        {
        }

        field(5; Amount; Decimal)
        {
        }

        field(6; "Use Tax"; Boolean)
        {
        }

        field(7; "Tax Type"; Code[20])
        {
        }

        field(8; "Tax Account"; Code[20])
        {
            TableRelation = "G/L Account";
        }

        field(9; "Tax Amount"; Decimal)
        {
        }

        field(10; Project; Code[20])
        {
            Caption = 'Project';
            TableRelation = Job;
        }

        field(11; Account; Code[20])
        {
            Caption = 'Account';
            TableRelation = "G/L Account";
        }

        field(12; "Is Debit"; Boolean)
        {
        }

        // Import tracking fields
        field(20; Status; Enum "Gen Jnl Import Status")
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
        }

        field(21; "Error Message"; Text[250])
        {
        }

        field(22; "Imported On"; DateTime)
        {
        }

        field(23; "Imported By"; Code[50])
        {
        }

        field(24; "Gen. Journal Line No."; Integer)
        {
        }

        field(25; "Document Type"; Text[20])
        {
            Caption = 'Document Type';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(Key1; Status)
        {
        }

        key(Key2; Reference)
        {
        }
    }
}
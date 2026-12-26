table 50161 "Api Log Entries"
{
    Caption = 'Api Log Entries';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; "Created At"; DateTime)
        {

        }
        field(3; Endpoint; Text[250])
        {

        }
        field(4; "Request Body"; Blob)
        {
            Subtype = memo;
        }
        field(5; "Reponse Body"; text[500])
        {
            //Subtype = memo;
        }
        field(6; "Status Code"; Integer)
        {

        }
        field(7; Success; Boolean)
        {
        }
        field(8; "Error Message"; Text[250])
        {

        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }


    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}
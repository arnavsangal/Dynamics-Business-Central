table 50160 "Api Setup Table"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Client ID"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Client Secret"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Tenant ID"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Token End Point"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Scope; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Base URL"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Access Token"; Text[2048])
        {
            //Subtype = memo; //Take it as blob as Access Token is generally long and memo is to define that it is of text type
        }
        field(9; "Token Expiry"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Last Token Refresh"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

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
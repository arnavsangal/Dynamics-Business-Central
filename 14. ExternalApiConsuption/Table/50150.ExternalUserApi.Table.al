table 50150 "API User"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "ID"; Integer)
        {
            DataClassification = CustomerContent;
        }

        field(2; "Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }

        field(3; "Username"; Text[50])
        {
            DataClassification = CustomerContent;
        }

        field(4; "Email"; Text[100])
        {
            DataClassification = CustomerContent;
        }

        field(5; "Street"; Text[100])
        {
            DataClassification = CustomerContent;
        }

        field(6; "Suite"; Text[50])
        {
            DataClassification = CustomerContent;
        }

        field(7; "City"; Text[50])
        {
            DataClassification = CustomerContent;
        }

        field(8; "Zip Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }

        field(9; "Latitude"; Decimal)
        {
            DataClassification = CustomerContent;
        }

        field(10; "Longitude"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "ID")
        {
            Clustered = true;
        }
    }
}
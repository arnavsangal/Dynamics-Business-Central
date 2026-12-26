table 50162 "Graph Users"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "User Id"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Display Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Email; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "User Principal Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "User Id")
        {
            Clustered = true;
        }
    }
}
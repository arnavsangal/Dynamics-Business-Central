table 50121 "Travel Advance Table"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Advance No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = True;
            Editable = false;
        }
        field(2; "Employee No."; Integer)
        {
            DataClassification = ToBeClassified;
            TableRelation = "Employee Master";

            trigger OnValidate()
            var
                EmployeeMaster: Record "Employee Master";
            begin
                EmployeeMaster.Get("Employee No.");
                "Employee Name" := EmployeeMaster."Employee Name";
            end;
        }
        field(3; "Employee Name"; Text[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(4; "Request Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Purpose"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Status"; Enum "Advance Status")
        {
            DataClassification = ToBeClassified;
            Editable = False;
        }
    }

    keys
    {
        key(Key1; "Advance No.")
        {
            Clustered = true;
        }
    }
}
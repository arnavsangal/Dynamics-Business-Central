table 50801 "Department Table"
{
    DataClassification = CustomerContent;
    Caption = 'Department Table';

    LookupPageId = "Department List";
    DrillDownPageId = "Department List";
    fields
    {
        field(1; "Department ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Department ID';
            AutoIncrement = true;
            Editable = false;
        }
        field(2; "Department Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Department Name';
        }
        field(3; "isActive"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'isActive';
            InitValue = true;
        }
    }

    keys
    {
        key(PK; "Department ID")
        {
            Clustered = true;
        }
        key(DepartmentNameKey; "Department Name")
        {
        }
    }
}
table 50120 "Employee Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Employee No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
            Editable = False;
        }
        field(2; "Employee Name"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Department"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Joining Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Travel Limit"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Total Advance Amount"; Decimal)
        {
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("Travel Advance Table".Amount
            Where("Employee No." = field("Employee No."),
            Status = const(Approved)));
        }
        field(7; "Blocked"; Boolean)
        {
            Editable = false;
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Employee No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Employee No.", "Employee Name")
        {
        }
    }
    // trigger OnInsert()
    // var
    //     TravelAdvanceManagement: Codeunit "Travel Advance Management";
    // begin
    //     TravelAdvanceManagement.UpdateBlockedStatus(Rec);
    // end;
}
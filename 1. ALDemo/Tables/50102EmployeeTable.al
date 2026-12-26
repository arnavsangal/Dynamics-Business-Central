table 50802 "Employee Table"
{
    DataClassification = CustomerContent;
    Caption = 'Employee Table';

    LookupPageId = "Employees List";
    DrillDownPageId = "Employees List";

    fields
    {
        field(1; "Employee ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Employee ID';
            AutoIncrement = true;
            Editable = false;
        }
        field(2; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Employee Name';
            NotBlank = true;
        }
        field(3; "Email"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Email';
        }
        field(4; "Join Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Join Date';

            trigger OnValidate()
            begin
                if "Join Date" > Today() then
                    Error('Join Date Cannot be in future');
            end;
        }
        field(5; "Salary"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Salary';
            trigger OnValidate()
            begin
                if "Salary" <= 0 then
                    Error('Salary Cannot be Zero or negative');
            end;
        }
        field(6; "Status"; Enum Status)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
        }
        field(7; "Department ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Department ID';
            TableRelation = "Department Table"."Department ID";
            Trigger OnValidate()
            var
                Department: Record "Department Table";
            begin
                if Department.Get("Department Id") then
                    if not (Department."isActive") then
                        Error('Department %1 is Inactive',
                        Department."Department Name");
            end;
        }
    }

    keys
    {
        key(PK; "Employee ID")
        {
            Clustered = true;
        }
    }

    trigger onInsert()
    begin
        if "Employee Name" = '' then
            Error('Employee Name cannot be leave blank');

        if "Join Date" = 0D then
            "Join Date" := Today();

        Status := Status::Active;
    end;

}

enum 50803 Status
{
    Caption = 'Status';

    value(0; "Active")
    {
        Caption = 'Active';
    }
    value(1; "Inactive")
    {
        Caption = 'Inactive';

    }
    value(2; "Suspended")
    {
        Caption = 'Suspended';
    }

}
tableextension 50801 "Employee Table Ext" extends "Employee Table"
{
    fields
    {
        field(50101; "Mobile Number"; Text[30])
        {
            Caption = 'Mobile Number';
            ExtendedDatatype = PhoneNo;
            DataClassification = CustomerContent;
            NotBlank = True;
        }
        field(50102; "PAN Number"; Code[10])
        {
            Caption = 'PAN Number';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if StrLen("PAN Number") <> 10 then
                    Error('PAN Number Is Invalid');
            end;
        }
        field(50103; "Employee Category"; Enum "Employee Category")
        {
            Caption = 'Employee Category';
            DataClassification = CustomerContent;
            InitValue = Permanent;
        }
        field(50104; "Emergency Contact"; Text[30])
        {
            Caption = 'Emergency Contact';
            ExtendedDatatype = PhoneNo;
            DataClassification = CustomerContent;
            NotBlank = True;
        }
    }
}

enum 50802 "Employee Category"
{
    Caption = 'Employee Category';
    value(0; "Permanent")
    {
        Caption = 'Permanent';
    }
    value(1; "Contract")
    {
        Caption = 'Contract';
    }
    value(2; "Intern")
    {
        Caption = 'Intern';
    }

}
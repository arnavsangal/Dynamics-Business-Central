tableextension 50130 "Customer Table Ext" extends Customer
{
    fields
    {
        field(50130; "Credit Approval Required"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50131; "Credit Approval Status"; Enum "Credit Approval Status")
        {
            DataClassification = ToBeClassified;
        }
        field(50132; "Credit Approved By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50133; "Credit Approved DateTime"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(50134; "Overdue Invoice Exists"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50135; "Pending Credit Requests"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula =
            count("Credit Approval Entry"
            where("Customer No." = field("No."),
            Status = const(Pending)));
        }
        field(50136; "Last Credit Check DateTime"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(50138; "Available Credit"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }


    local procedure CalAmount()
    begin
        if "Balance (LCY)" > "Credit Limit (LCY)" then
            "Available Credit" := 0
        else
            "Available Credit" := "Credit Limit (LCY)" - "Balance (LCY)";
    end;
}
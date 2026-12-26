table 50130 "Credit Approval Entry"
{
    DataClassification = ToBeClassified;
    Caption = 'Credit Approval Entry';
    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            AutoIncrement = true;
        }
        field(2; "Approval No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Status"; Enum "Credit Approval Status")
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer;
            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if "Customer No." = '' then
                    exit;

                if not Customer.Get("Customer No.") then
                    Error('Customer %1 does not exist.', "Customer No.");

                Customer.CalcFields("Balance (LCY)");

                "Customer Name" := Customer.Name;
                "Outstanding Amount" := Customer."Balance (LCY)";
                "Credit Limit" := Customer."Credit Limit (LCY)";
            end;
        }
        field(5; "Customer Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Document Type"; Enum "Sales Document Type")
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Sales Header"
            // where("Document Type" = field("Document Type"));
        }

        field(8; "Requested Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                "Excess Amount" :=
                "Outstanding Amount" + "Requested Amount" - "Credit Limit";
                if "Excess Amount" < 0 then
                    "Excess Amount" := 0
            end;
        }
        field(9; "Outstanding Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Credit Limit"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Excess Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        // field(12; "Requested By"; Code[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(13; "Requested DateTime"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        // field(14; "Approved By"; Code[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(15; "Approved DateTime"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        // field(16; "Reject Reason"; Text[250])
        // {
        //     DataClassification = ToBeClassified;
        // }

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
table 50151 "Weather Api Table"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Id; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Temp; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(3; Date; Text[30])
        {
            DataClassification = ToBeClassified;

        }
        field(4; Time; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5; ConditionCode; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Description; Text[35])
        {
            DataClassification = ToBeClassified;
        }
        field(7; Currently; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        //      "temp": 22,
        // "date": "2026-11-22",
        // "time": "23:22",
        // "condition_code": "27",
        // "description": "Clear",
        // "currently": "night",
    }

    keys
    {
        key(Key1; Id)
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
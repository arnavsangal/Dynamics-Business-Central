tableextension 60201 "Customer Table Ext" extends "Customer"
{
    fields
    {
        field(60102; "Follow Up Status"; Enum FollowUpStatus)
        {
            Caption = 'Follow-up Status';
            DataClassification = CustomerContent;
        }
        field(60103; "Follow Up Priority"; Enum FollowUpPriority)
        {
            Caption = 'Follow-Up Priority';
            DataClassification = CustomerContent;
        }
        field(60104; "Next Follow Up Date"; Date)
        {
            Caption = 'Next Follow-Up Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if (Rec."Follow Up Status" <> Rec."Follow Up Status"::Completed) and
                (Rec."Next Follow Up Date" < Today) then
                    Error('Follow Up Date cannot be early than Today');
            end;
        }
        field(60105; "Last Follow Up Date"; Date)
        {
            Caption = 'Last Follow-Up Date';
            DataClassification = CustomerContent;
        }
        field(60106; "Follow Up Notes"; Text[1000])
        {
            Caption = 'Follow-Up Notes';
            DataClassification = CustomerContent;
        }
    }
}
page 50802 "Department Card"
{
    PageType = Card;
    SourceTable = "Department Table";

    Caption = 'Department Card';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Department ID"; Rec."Department ID")
                {
                    ApplicationArea = All;
                }
                field("Department Name"; Rec."Department Name")
                {
                    ApplicationArea = All;
                }
                field("isActive"; Rec."isActive")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
page 50801 "Department List"
{
    PageType = List;
    SourceTable = "Department Table";
    Caption = 'Department List';
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Department Card";

    layout
    {
        area(Content)
        {
            repeater(General)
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
page 50803 "Employees List"
{
    PageType = List;
    SourceTable = "Employee Table";

    Caption = 'Employees List';
    UsageCategory = Lists;
    ApplicationArea = All;
    CardPageId = "Employees Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Employee ID"; Rec."Employee ID")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                }
                field("Email"; Rec."Email")
                {
                    ApplicationArea = All;
                }
                field("Join Date"; Rec."Join Date")
                {
                    ApplicationArea = All;
                }
                field("Salary"; Rec."Salary")
                {
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                }
                field("Department ID"; Rec."Department ID")
                {
                    ApplicationArea = ALL;
                }
            }
        }
    }
}
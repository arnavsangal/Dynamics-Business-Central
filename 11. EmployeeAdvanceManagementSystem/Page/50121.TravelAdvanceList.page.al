page 50121 "Travel Advance List Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Travel Advance Table";

    layout
    {
        area(Content)
        {
            repeater(Gernal)
            {
                field("Advance No."; Rec."Advance No.")
                {
                    ApplicationArea = all;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = all;
                }
                field(Purpose; Rec.Purpose)
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Approve Advance")
            {
                Caption = 'Approve Advance';

                trigger OnAction()
                var
                    TravelAdvanceManagement: Codeunit "Travel Advance Management";
                begin
                    TravelAdvanceManagement.ApproveAdvance(Rec);
                end;
            }
        }
    }
}
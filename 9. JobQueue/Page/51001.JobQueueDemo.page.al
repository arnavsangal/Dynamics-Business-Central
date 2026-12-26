page 51001 "Job Queue Demo Page"
{
    PageType = list;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Job Queue Log Demo Table";

    layout
    {
        area(Content)
        {
            repeater(gernal)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field(Message; Rec.Message)
                {
                }
            }
        }
    }
}
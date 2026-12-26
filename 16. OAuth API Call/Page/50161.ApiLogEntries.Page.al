page 50161 "Api Log Entries"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Api Log Entries";

    layout
    {
        area(Content)
        {
            repeater(Gernal)
            {
                field("Entry No."; Rec."Entry No.")
                {

                }
                field("Created At"; Rec."Created At")
                {

                }
                field(Endpoint; Rec.Endpoint)
                {

                }
                field("Request Body"; Rec."Request Body")
                {

                }
                field("Reponse Body"; Rec."Reponse Body")
                {

                }
                field("Status Code"; Rec."Status Code")
                {

                }
                field("Error Message"; Rec."Error Message")
                {

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}
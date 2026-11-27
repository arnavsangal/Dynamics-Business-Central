page 50162 "Graph Users Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Graph Users";

    layout
    {
        area(Content)
        {
            repeater(Gernal)
            {
                field("User Id"; Rec."User Id")
                {

                }
                field("Display Name"; Rec."Display Name")
                {

                }
                field(Email; Rec.Email)
                {

                }
                field("User Principal Name"; Rec."User Principal Name")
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
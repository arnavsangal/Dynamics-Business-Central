page 50150 "API User List"
{
    PageType = List;
    ApplicationArea = All;
    SourceTable = "API User";
    UsageCategory = Lists;
    Caption = 'API Users';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("ID"; Rec."ID")
                {
                    ApplicationArea = All;
                }

                field("Name"; Rec."Name")
                {
                    ApplicationArea = All;
                }

                field("Username"; Rec."Username")
                {
                    ApplicationArea = All;
                }

                field("Email"; Rec."Email")
                {
                    ApplicationArea = All;
                }

                field("City"; Rec."City")
                {
                    ApplicationArea = All;
                }

                field("Zip Code"; Rec."Zip Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ExternaUser)
            {
                Caption = 'Import External User';
                Promoted = True;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    CallUser: Codeunit "External Api Consume";
                begin
                    CallUser.ExternalApi();
                end;
            }
        }

    }
}
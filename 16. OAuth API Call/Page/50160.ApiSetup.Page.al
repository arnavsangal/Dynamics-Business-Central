page 50160 "Api Setup Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Api Setup Table";

    layout
    {
        area(Content)
        {
            repeater(Gernal)
            {
                field("Primary Key"; Rec."Primary Key")
                {
                    ApplicationArea = All;
                }
                field("Client ID"; Rec."Client ID")
                {
                    ApplicationArea = All;
                }
                field("Client Secret"; Rec."Client Secret")
                {
                    ApplicationArea = All;
                }
                field("Tenant ID"; Rec."Tenant ID")
                {
                    ApplicationArea = All;
                }
                field("Token End Point"; Rec."Token End Point")
                {
                    ApplicationArea = All;
                }
                field(Scope; Rec.Scope)
                {
                    ApplicationArea = All;
                }
                field("Base URL"; Rec."Base URL")
                {
                    ApplicationArea = All;
                }
                field("Access Token"; Rec."Access Token")
                {
                    ApplicationArea = All;
                }
                field("Token Expiry"; Rec."Token Expiry")
                {
                    ApplicationArea = All;
                }
                field("Last Token Refresh"; Rec."Last Token Refresh")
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
            action(ActionName)
            {

                trigger OnAction()
                var
                    OAuthManagement: Codeunit "OAuth Management";
                begin
                    OAuthManagement.GetAccessToken();
                end;
            }
        }
    }
}
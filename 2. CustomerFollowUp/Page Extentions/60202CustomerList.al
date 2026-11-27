pageextension 60202 "Customer List Ext" extends "Customer List"
{
    layout
    {
        addafter(Contact)
        {
            field("Follow Up Status"; Rec."Follow Up Status")
            {
                ApplicationArea = All;
            }
            field("Follow Up Priority"; Rec."Follow Up Priority")
            {
                ApplicationArea = All;
            }
            field("Next Follow Up Date"; Rec."Next Follow Up Date")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addLast(processing)
        {
            action(ShowOverDueFollowUp)
            {
                Caption = 'Show Over Due Follow Up';
                ApplicationArea = All;
                trigger OnAction()
                var
                    CustomerFollowUpMangement: Codeunit CustomerFollowUpMangement;
                    Customer: Record "Customer";
                begin
                    CustomerFollowUpMangement.GetOverDueFollowUp(Customer);
                    if Customer.IsEmpty() then
                        Page.Run(Page::"Customer List", Customer)
                    else
                        Error('No OverDue Follow up Exist');
                end;
            }
        }
    }
}
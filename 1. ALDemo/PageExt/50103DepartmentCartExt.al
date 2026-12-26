pageextension 50803 "Department Card Ext" extends "Department Card"
{
    actions
    {
        addlast(Processing)
        {
            action(ShowDepatmentStatus)
            {
                Caption = 'Show Department Status';
                ApplicationArea = All;
                trigger OnAction()
                var
                    Department: Record "Department Table";
                begin
                    if Department.Get(Rec."Department Id") then
                        Message('Department Status:%1',
                        Department."isActive")
                    else
                        Error('Department Not Exist');
                end;
            }
        }
    }
}
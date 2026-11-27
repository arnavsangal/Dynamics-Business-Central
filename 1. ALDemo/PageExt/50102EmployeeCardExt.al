pageextension 50802 "Employee Card Ext" extends "Employees Card"
{
    layout
    {
        addafter("Email")
        {
            field("Mobile Number"; Rec."Mobile Number")
            {
                ApplicationArea = All;
            }
            field("Emergency Contact"; Rec."Emergency Contact")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addlast(Processing)
        {
            action(ShowDepartmentName)
            {
                Caption = 'Show Department Name';
                ApplicationArea = All;
                trigger OnAction()
                var
                    Department: Record "Department Table";
                begin
                    if Department.Get(Rec."Department ID") then
                        Message('Department Name: %1',
                        Department."Department Name")
                    else
                        Error('Department Not Found');
                end;
            }
            action(ShowDepatmentStatus)
            {
                Caption = 'Show Department Status';
                ApplicationArea = All;
                trigger OnAction()
                var
                    Department: Record "Department Table";
                begin
                    if Department.Get(Rec."Department Id") then
                        if Department."isActive" then
                            Message('Department Status: Active')
                        else
                            Message('Department Status: inactive')
                    else
                        Error('Department Not Exist');
                end;
            }
            action(MoveToHR)
            {
                Caption = 'Move To HR';
                ApplicationArea = All;
                trigger OnAction()
                var
                    Department: Record "Department Table";
                begin
                    if Department.Get(2) then begin
                        Rec."Department Id" := Department."Department ID";
                        Rec.Modify();

                        Message('Employee moved to HR');
                    end else
                        Error('Department Id not Found');
                end;
            }
            action(ActivateEmployee)
            {
                Caption = 'Activate Employee';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    PrepareEmployeeForActivation(Rec);
                    Rec.Modify(true);

                    Message('Employee %1 Status has been changed to %2',
                    Rec."Employee Name",
                    Rec."Status");
                end;
            }

        }
    }

    local procedure PrepareEmployeeForActivation(
        var Employee: Record "Employee Table"
    )
    begin
        if Employee."Status" <> "Status"::Active then
            Employee.Validate("Status", "Status"::Active);

        if Employee."Join Date" = 0D then
            Employee.Validate("Join Date", Today());
    end;
}
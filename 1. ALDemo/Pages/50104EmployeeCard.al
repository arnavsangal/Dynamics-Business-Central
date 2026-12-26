page 50804 "Employees Card"
{
    PageType = Card;
    SourceTable = "Employee Table";

    Caption = 'Employees Card';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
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
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(EmployeeInfo)
            {
                Caption = 'Employee Info';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Message(
                        'Employee Name: %1 Department ID: %2',
                        Rec."Employee Name", Rec."Department ID");
                end;
            }
            action(EmployeeActive)
            {
                Caption = 'Employee Active';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec."Status" := Status::Active;
                    Rec.Modify();
                    Message('Employee Active');
                end;
            }
            action(EmployeeInactive)
            {
                Caption = 'Employee Inactive';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec.Status := Status::Inactive;
                    Rec.Modify();

                    Message('Employee Inactive');
                end;
            }
            action(EmployeeSuspended)
            {
                Caption = 'Employee Suspended';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec."Status" := Status::Suspended;
                    Rec.Modify();

                    Message('Employee Suspended');
                end;
            }
            action(DeleteEmployee)
            {
                Caption = 'Delete Employee';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec.Delete();
                    Message('Employe Deleted');
                end;
            }
        }
    }
}
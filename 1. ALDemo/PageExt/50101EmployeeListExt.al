pageextension 50801 "Employee List Ext" extends "Employees List"
{
    layout
    {
        addafter("Email")
        {
            field("PAN Number"; Rec."PAN Number")
            {
                ApplicationArea = All;
            }
        }
        addbefore("Email")
        {
            field("Mobile Number"; Rec."Mobile Number")
            {
                ApplicationArea = All;
            }
        }
        modify("Status")
        {
            Editable = false;
        }
    }
    actions
    {
        addlast(Processing)
        {
            action(ShowFirstActiveEmployee)
            {
                ApplicationArea = All;
                Caption = 'Show First Active Employee';
                trigger OnAction()
                var
                    EmployeeManagement: CodeUnit "Employee Management";
                    Employee: Record "Employee Table";
                begin
                    if EmployeeManagement.GetFirstEmployeeByStatus(
                    Status::Active, Employee) then
                        Message('Employee Found Name: %1 Department Id: %2',
                        Employee."Employee Name", Employee."Department ID")
                    else
                        error('No Employee Found');
                end;
            }
            action(ShowFirstHREmployee)
            {
                ApplicationArea = All;
                Caption = 'Show First HR Employee';
                trigger OnAction()
                var
                    EmployeeManagement: Codeunit "Employee Management";
                    Employee: Record "Employee Table";
                begin
                    if EmployeeManagement.GetFirstEmployeeByDepartment(2, Employee) then
                        Message('Employee Name: %1 Status: %2',
                            Employee."Employee Name",
                            Employee."Status"
                        )
                    else
                        Error('No Employee Found at all');
                end;
            }
            action(ActiveEmployeeCount)
            {
                Caption = 'Active Employee Count';
                ApplicationArea = All;
                trigger OnAction()
                var
                    TotalActiveEmployee: Integer;
                    EmployeeManagement: Codeunit "Employee Management";
                begin
                    TotalActiveEmployee := EmployeeManagement.GetEmployeeCountByStatus("Status"::Active);
                    Message('Active Employee Count: %1',
                    TotalActiveEmployee);
                end;
            }
            action(SuspendAllEmployeeAction)
            {
                Caption = 'Suspend All Active Employee';
                ApplicationArea = All;
                trigger OnAction()
                var
                    EmployeeManagement: Codeunit "Employee Management";
                    SuspendedEmployeeCount: Integer;
                    EmployeeNewStatus: Enum "Status";
                begin
                    If not Confirm('Do you want to Suspend all the active Employee',
                    false)
                    then
                        exit;

                    EmployeeNewStatus := "Status"::Suspended;
                    SuspendedEmployeeCount := EmployeeManagement.ChangeEmployeeSetStatus("Status"::Active, "Status"::Suspended);

                    Message('%1 Number of Active Employees were %2',
                    SuspendedEmployeeCount,
                    EmployeeNewStatus);
                end;
            }
            action(SalaryGreaterThan50000)
            {
                Caption = 'Salary Greater Than 50000';
                ApplicationArea = All;
                trigger OnAction()
                var
                    Employee: Record "Employee Table";
                begin
                    Employee.SetFilter("Salary", '>50000');
                    if Employee.FindSet() then
                        repeat
                            Message('Employee Name: %1', Employee."Employee Name");
                        until Employee.Next() = 0
                    else
                        Error('No Employee with Salary More than 50000 exist');
                end;
            }
            action(EmployeesNotInHR)
            {
                Caption = 'Employees Not In HR';
                ApplicationArea = All;
                trigger OnAction()
                var
                    Employee: Record "Employee Table";
                begin
                    Employee.SetFilter("Department ID", '<>2');
                    if Employee.FindSet() then
                        repeat
                            Message('Employee Name: %1\Department ID: %2',
                            Employee."Employee Name",
                            Employee."Department Id");
                        until
                            Employee.Next() = 0
                    else
                        Error('No employees outside HR were found.');
                end;
            }
            action(CompareCount)
            {
                Caption = 'Compare Count';
                ApplicationArea = All;
                trigger OnAction()
                var
                    EmployeeManagement: Codeunit "Employee Management";
                    ActiveEmployeeCount: Integer;
                    InactiveEmloyeeCount: Integer;
                    SuspendedEmployeeCount: integer;
                    TotalEmployeeCount: Integer;
                begin
                    ActiveEmployeeCount := EmployeeManagement.GetEmployeeCountByStatus("Status"::Active);
                    InactiveEmloyeeCount := EmployeeManagement.GetEmployeeCountByStatus("Status"::Inactive);
                    SuspendedEmployeeCount := EmployeeManagement.GetEmployeeCountByStatus("Status"::Suspended);
                    TotalEmployeeCount := EmployeeManagement.GetAllEmployeeCount();

                    Message('Active employee: %1\Inactive Employee %2\Suspended Employee %3\Total Employee: %4',
                            ActiveEmployeeCount,
                            InactiveEmloyeeCount,
                            SuspendedEmployeeCount,
                            TotalEmployeeCount);
                end;
            }
            action(CountHrEmployeeByStatus)
            {
                Caption = 'Count HR Employee By Status';
                ApplicationArea = All;
                trigger OnAction()
                var
                    EmployeeManagement: Codeunit "Employee Management";
                    ActiveHrEmployeeCount: Integer;
                    InActiveHrEmployeeCount: Integer;
                    SuspendedHrEmployeeCount: Integer;
                begin
                    ActiveHrEmployeeCount := EmployeeManagement.GetEmployeeCountByStatusAndDepartment("Status"::Active, 2);
                    InActiveHrEmployeeCount := EmployeeManagement.GetEmployeeCountByStatusAndDepartment("Status"::Inactive, 2);
                    SuspendedHrEmployeeCount := EmployeeManagement.GetEmployeeCountByStatusAndDepartment("Status"::Suspended, 2);

                    Message('Active HR Employee Count: %1\Inactive HR Employee Count: %2\Suspended HR Employee Count: %3',
                            ActiveHrEmployeeCount,
                            InActiveHrEmployeeCount,
                            SuspendedHrEmployeeCount);
                end;
            }
            action(ImportEmployeeCSV)
            {
                Caption = 'Import Employee CSV';
                ApplicationArea = All;
                Image = Import;

                trigger OnAction()
                var
                    EmployeeFileName: Text;
                    EmployeeInStream: InStream;
                    EmployeeImport: XmlPort "Employee Import";
                begin
                    if not UploadIntoStream(
                        'Select the Csv File to Upload',
                        '',
                        'CSV Files (*.csv)|*.csv',
                        EmployeeFileName,
                        EmployeeInStream
                        ) then
                        exit;

                    EmployeeImport.SetSource(EmployeeInStream);
                    EmployeeImport.Import();

                    Message('%1 file is Imported Sucessfully',
                    EmployeeFileName);

                    CurrPage.Update(false);
                end;
            }
        }
    }
}
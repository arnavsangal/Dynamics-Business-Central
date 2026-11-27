codeunit 50801 "Employee Management"
{
    procedure GetFirstEmployeeByStatus(
       EmployeeStatus: Enum "Status";
       var Employee: Record "Employee Table"
    ): Boolean
    begin
        Employee.Reset();
        Employee.SetRange("Status", EmployeeStatus);
        exit(Employee.FindFirst());
    end;

    procedure GetFirstEmployeeByDepartment(
        EmployeeDepartmentID: Integer;
        var Employee: Record "Employee Table"
    ): Boolean
    begin
        Employee.Reset();
        Employee.SetRange("Department ID", EmployeeDepartmentID);
        exit(Employee.FindFirst());
    end;

    procedure GetEmployeeCountByStatus(
        EmployeeStatus: Enum "Status"
    ) EmployeeCount: Integer
    var
        Employee: Record "Employee Table";
    begin
        Employee.SetRange("Status", EmployeeStatus);
        EmployeeCount := Employee.Count();
    end;

    procedure GetAllEmployeeCount() EmployeeCount: Integer
    var
        Employee: Record "Employee Table";
    begin
        EmployeeCount := Employee.Count();
    end;

    procedure GetEmployeeCountByStatusAndDepartment(
        EmployeeStatus: Enum "Status";
        EmployeeDepartment: Integer
    ) EmployeeCountByStatusAndDepartment: Integer
    var
        Employee: Record "Employee Table";
    begin
        Employee.SetRange("Status", EmployeeStatus);
        Employee.SetRange("Department ID", EmployeeDepartment);
        EmployeeCountByStatusAndDepartment := Employee.Count();
    end;

    procedure ChangeEmployeeSetStatus(
        EmployeeCurrStatus: Enum "Status";
        EmployeeNewStatus: Enum "Status"
    ) ChangeEmployeeStatusCount: Integer
    var
        Employee: Record "Employee Table";
    begin
        Employee.SetRange("Status", EmployeeCurrStatus);
        If Employee.FindSet(true) then begin
            repeat
                Employee.Validate("Status", EmployeeNewStatus);
                Employee.Modify(true);
                ChangeEmployeeStatusCount += 1;
            until
            Employee.Next() = 0;
        end;
    end;

    procedure UploadCsvFile(
        var FileName: Text;
        var FileInStream: InStream
    ): Boolean
    begin
        if not UploadIntoStream(
            'Select the Csv File to Upload',
            ' ',
            'CSV Files (*.csv)|*.csv',
            FileName,
            FileInStream
        ) then
            exit(false);
        exit(true);
    end;
}
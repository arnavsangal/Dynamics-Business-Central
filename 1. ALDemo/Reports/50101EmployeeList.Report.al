report 50841 "Employee List Report"
{
    Caption = 'Employee List Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = EmployeeListLayout;

    dataset
    {
        dataitem(Employee; "Employee Table")
        {
            RequestFilterFields =
                Status,
                "Join Date",
                "Department ID";

            column(EmployeeID; "Employee ID")
            {
            }

            column(EmployeeName; "Employee Name")
            {
            }

            column(Email; Email)
            {
            }

            column(JoinDate; "Join Date")
            {
            }

            column(MobileNumber; "Mobile Number")
            {
            }

            column(PANNumber; "PAN Number")
            {
            }

            column(Salary; Salary)
            {
            }

            column(Status; Status)
            {
            }

            column(EmployeeCategory; "Employee Category")
            {
            }

            column(EmergencyContact; "Emergency Contact")
            {
            }

            column(DepartmentID; "Department ID")
            {
            }

            column(DepartmentName; DepartmentName)
            {

            }

            trigger OnAfterGetRecord()
            begin
                Clear(DepartmentName);

                if (Department.Get("Department ID")) then
                    DepartmentName := Department."Department Name";
            end;
        }
    }

    rendering
    {
        layout(EmployeeListLayout)
        {
            Type = RDLC;
            LayoutFile = 'ReportLayout/EmployeeList.RDLC';
            Caption = 'Employee List';
        }
    }

    var
        Department: Record "Department Table";
        DepartmentName: Text[30];
}
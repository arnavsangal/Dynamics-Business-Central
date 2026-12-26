report 50120 "Employee Advance Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = EmployeeAdvance;

    dataset
    {
        dataitem("Employee"; "Employee Master")
        {
            RequestFilterFields = "Employee No.";
            column(EmployeeNo; "Employee No.")
            {
            }
            column(Employee_Name; "Employee Name")
            {
            }
            column(Department; Department)
            {
            }
            column(Travel_Limit; "Travel Limit")
            {
            }
            column(Total_Advance_Amount; "Total Advance Amount")
            {
            }

            dataitem("Travel Advance"; "Travel Advance Table")
            {
                DataItemLink =
                "Employee No." = field("Employee No.");

                column(Advance_No_; "Advance No.")
                {
                }
                column(Request_Date; "Request Date")
                {
                }
                column(Purpose; Purpose)
                {
                }
                column(Amount; Amount)
                {
                }
                column(Status; Status)
                {
                }
            }
        }
    }

    rendering
    {
        layout(EmployeeAdvance)
        {
            Type = RDLC;
            LayoutFile = './ReportLayouts/EmployeeAdvance.rdlc';
        }
    }
}
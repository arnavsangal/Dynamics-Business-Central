xmlport 50801 "Employee Import"
{
    Caption = 'Employee Import';
    Direction = Import;
    Format = VariableText;
    FieldSeparator = ',';
    TextEncoding = UTF8;
    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {
            tableelement(Employee; "Employee Table")
            {
                fieldelement(EmployeeName; Employee."Employee Name")
                {
                    FieldValidate = Yes;
                }
                fieldelement(EmployeeEmail; Employee."Email")
                {
                    FieldValidate = Yes;
                }
                fieldelement(EmployeeSalary; Employee."Salary")
                {
                    FieldValidate = Yes;
                }
            }
        }
    }

}
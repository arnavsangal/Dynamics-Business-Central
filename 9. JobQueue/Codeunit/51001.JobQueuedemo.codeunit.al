codeunit 51001 MyCodeunit
{
    trigger OnRun()
    begin
        CreateLog();
    end;

    local procedure CreateLog()
    var
        DemoLog: Record "Job Queue Log Demo Table";
        Customer: Record Customer;
    begin
        Clear(DemoLog);
        DemoLog.Init();
        DemoLog."Start Date" := CurrentDateTime;
        DemoLog.Message :=
        StrSubstNo(
            'Total Customer %1',
            Customer.Count());
        DemoLog.Insert();
    end;
}
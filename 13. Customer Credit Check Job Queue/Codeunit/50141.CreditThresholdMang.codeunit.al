codeunit 50141 "Credit Threshold Mang"
{
    trigger OnRun()
    begin
        UpdateCreditThreshold();
    end;

    local procedure UpdateCreditThreshold()
    var
        Customer: Record Customer;
    begin
        if Customer.FindSet() then
            repeat
                Customer.CalcFields("Balance (LCY)");
                if Customer."Balance (LCY)" >= Customer."Credit Limit (LCY)" then
                    Customer."Credit Threshold" := true
                else
                    Customer."Credit Threshold" := false;
                Customer.Modify(true);
            until Customer.Next() = 0;
    end;
}
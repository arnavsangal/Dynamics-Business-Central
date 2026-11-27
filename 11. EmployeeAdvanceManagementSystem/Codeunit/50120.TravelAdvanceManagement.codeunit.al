codeunit 50120 "Travel Advance Management"
{
    procedure ApproveAdvance(
        var TravelAdvance: Record "Travel Advance Table"
    )
    var
        Employee: Record "Employee Master";
    begin
        Employee.Get(TravelAdvance."Employee No.");
        Employee.CalcFields(Employee."Total Advance Amount");

        if Employee.Blocked then
            Error('Employee is Blocked Cannot Process Advance')
        else if (Employee."Total Advance Amount" + TravelAdvance.Amount) > Employee."Travel Limit" then
            Error('Travel limit exceeded.')
        else begin
            TravelAdvance.Validate(Status, TravelAdvance.Status::Approved);
            TravelAdvance.Modify(True);
            Employee.Get(TravelAdvance."Employee No.");
            UpdateBlockedStatus(Employee);
        end;
    end;

    procedure UpdateBlockedStatus(var Employee: Record "Employee Master")
    begin
        Employee.CalcFields("Total Advance Amount");
        Employee.Blocked :=
            Employee."Total Advance Amount" >=
            Employee."Travel Limit";

        Employee.Modify(true);
    end;
}
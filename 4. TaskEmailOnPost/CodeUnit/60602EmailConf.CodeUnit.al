codeunit 60601 "Email Mangement"
{
    procedure EmailMessage(
        var SalesHeader: Record "Sales Header"
        )
    var
        Customer: Record "Customer";
        TempEmailItem: Record "Email Item" temporary;
        EmailScenario: Enum "Email Scenario";
    begin
        if not Customer.Get(SalesHeader."Sell-to Customer No.") then
            exit;
        if Customer."E-Mail" = '' then
            exit;
        TempEmailitem."Send to" := Customer."E-Mail";
        TempEmailItem.Subject := (StrSubstNo('Sales Order %1 Posted', SalesHeader."No."));
        TempEmailItem.SetBodyText(StrSubstNo('Your Sales Order %1 has been Posted', SalesHeader."No."));

        TempEmailItem.Send(false, EmailScenario::Default);
    end;
}
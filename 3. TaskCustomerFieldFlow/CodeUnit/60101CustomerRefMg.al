codeunit 60101 "Customer Ref No. Management"
{
    [EventSubscriber(ObjectType::Table,
    DataBase::"Sales Header",
    'OnAfterCheckSellToCust',
    '',
    false,
    false)]
    local procedure SalesHeaderOnAfterCheckSellToCust(
        var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; Customer: Record Customer; CurrentFieldNo: Integer)
    begin
        if Customer.Get(SalesHeader."Sell-to Customer No.") then
            SalesHeader.Validate("Reference No.", Customer."Reference No.")
    End;
}
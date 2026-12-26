codeunit 50131 "Credit Approval Subscribers"
{
    [EventSubscriber(ObjectType::Page,
    Page::"Sales Order",
    'OnBeforePostSalesOrder',
    '',
    false,
    false)]
    local procedure BeforePostSalesOrder(var SalesHeader: Record "Sales Header"; PostingCodeunitID: Integer; Navigate: Enum "Navigate After Posting")
    var
        CreditApprovalManagement: Codeunit "Credit Approval Management";
        Customer: Record Customer;
    begin
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            exit;

        if not Customer.Get(SalesHeader."Sell-to Customer No.") then
            Error('Customer %1 does not exist.', SalesHeader."Sell-to Customer No.");

        SalesHeader.CalcFields(Amount);

        if not CreditApprovalManagement.CheckCustomerCredit(Customer, SalesHeader.Amount) then begin
            CreditApprovalManagement.CreateCreditApprovalRequest(Customer, SalesHeader);
            Commit();
            Error('Credit Limit Exeed for Customer %1 %1', Customer."No.", SalesHeader.Amount);
        end;

    end;
}
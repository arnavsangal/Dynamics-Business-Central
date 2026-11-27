codeunit 50132 "Credit Approval Test"
{
    Subtype = Test;
    [Test]
    procedure ifCreditLimitExceed()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        CreditAppEntry: Record "Credit Approval Entry";
        CreditAppMang: Codeunit "Credit Approval Management";
    //Assert: Codeunit "Assert";
    begin
        CreateCustomer(Customer, 1000);
        CreateSalesOrder(Customer."No.", SalesHeader);

        if CreditAppMang.CheckCustomerCredit(Customer, SalesHeader.Amount) then
            CreditAppMang.CreateCreditApprovalRequest(Customer, SalesHeader);
        CreditAppEntry.SetRange("Document No.", SalesHeader."No.");
        if not CreditAppEntry.FindFirst() then
            Message('Test Fail');
    end;

    var
        myInt: Integer;

    local procedure CreateCustomer(
        var Customer: Record Customer;
        CreditLimit: Decimal)
    begin
        Customer.Init();

        Customer.Validate(
            "No.",
            CopyStr(Format(CreateGuid()), 1, 20));

        Customer.Validate(Name, 'Test Customer');

        Customer.Validate("Credit Limit (LCY)", CreditLimit);
        Customer.Validate("Gen. Bus. Posting Group", 'EXPORT');
        Customer.Validate("VAT Bus. Posting Group", 'EXPORT');
        Customer.Validate("Customer Posting Group", 'FOREIGN');
        Customer.Insert(true);
    end;

    local procedure CreateSalesOrder(
    CustomerNo: Code[20];
    var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesHeader.Init();
        SalesHeader.Validate(
            "Document Type",
            SalesHeader."Document Type"::Order);

        SalesHeader.Insert(true);

        SalesHeader.Validate(
            "Sell-to Customer No.",
            CustomerNo);

        SalesHeader.Modify(true);

        SalesLine.Init();
        SalesLine.Validate("Document Type", SalesHeader."Document Type");

        SalesLine.Validate("Document No.", SalesHeader."No.");

        SalesLine.Validate(Type, SalesLine.Type::Item);

        SalesLine.Validate("No.", '1000');

        SalesLine.Validate(Quantity, 1);

        SalesLine.Insert(true);
    end;
}
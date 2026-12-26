codeunit 50140 "Sales Order Flow Test"
{
    Subtype = Test;

    [Test]
    procedure SalesOrderCanBePosted()
    var
        Customer: Record Customer;
        Item: Record Item;
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        SalesPost: Codeunit "Sales-Post";
        SalesOrderPg: TestPage "Sales Order";
    begin

        CreateCustomer(Customer);
        //CreateItem(Item);
        CreateSalesOrder(Customer."No.", '1000', 2, 1000, SalesHeader);
        //ReleaseSalesDocument.Run(SalesHeader);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        //SalesPost.Run(SalesHeader);
        SalesOrderPg.OpenEdit();
        SalesOrderPg.GoToRecord(SalesHeader);
        SalesOrderPg.Post.Invoke();
        SalesInvoiceHeader.SetRange("Order No.", SalesHeader."No.");

        if not SalesInvoiceHeader.FindFirst() then
            Error('Posted Sales Invoice was not created.');

        CustLedgerEntry.SetRange("Customer No.", Customer."No.");

        CustLedgerEntry.SetRange("Document No.", SalesInvoiceHeader."No.");

        if not CustLedgerEntry.FindFirst() then
            Error('Customer Ledger Entry was not created.');
    end;

    local procedure CreateCustomer(
        var Customer: Record Customer)
    begin
        Customer.Init();

        Customer.Validate(Name, 'TEST CUSTOMER');

        Customer.Validate("Gen. Bus. Posting Group", 'EXPORT');
        Customer.Validate("VAT Bus. Posting Group", 'EXPORT');
        Customer.Validate("Customer Posting Group", 'FOREIGN');

        Customer.Insert(true);
    end;

    local procedure CreateItem(
        var Item: Record Item)
    begin
        Item.Init();

        Item.Validate(Description, 'TEST ITEM');

        Item.Validate(Type, Item.Type::Inventory);

        Item.Validate("Base Unit of Measure", 'PCS');

        Item.Validate("Gen. Prod. Posting Group", 'RETAIL');
        Item.Validate("Inventory Posting Group", 'FINISHED');
        Item.Validate("VAT Prod. Posting Group", 'GST15');


        Item.Insert(true);
    end;

    local procedure CreateSalesOrder(
        CustomerNo: Code[20];
        ItemNo: Code[20];
        Quantity: Decimal;
        UnitPrice: Decimal;
        var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesHeader.Init();

        SalesHeader.Validate("Document Type", SalesHeader."Document Type"::Order);

        SalesHeader.Insert(true);

        SalesHeader.Validate("Sell-to Customer No.", CustomerNo);

        SalesHeader.Modify(true);

        SalesLine.Init();

        SalesLine.Validate("Document Type", SalesHeader."Document Type");

        SalesLine.Validate("Document No.", SalesHeader."No.");

        SalesLine.Validate(Type, SalesLine.Type::Item);

        SalesLine.Validate("No.", ItemNo);

        SalesLine.Validate(Quantity, Quantity);

        SalesLine.Insert(true);
    end;
}
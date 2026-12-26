codeunit 60303 "Copy Data to Sales Order"
{
    procedure CopyDataToSalesOrder()
    var
        StgSalesTable: Record "Sales Staging Table";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        LastCustomerNo: Code[20];
    begin
        StgSalesTable.SetCurrentKey("Sell-to Customer No.");
        StgSalesTable.SetRange(Status, StgSalesTable.Status::Validated);

        if StgSalesTable.FindSet() then
            repeat

                if StgSalesTable."Sell-to Customer No." <> LastCustomerNo then begin
                    Clear(SalesHeader);
                    SalesHeader.Init();// To initailized the sales header so it creates a new sales header for new Sales Order
                    SalesHeader."Document Type" := SalesHeader."Document Type"::Order;// SoBc Know I am creating a Sales Order
                    SalesHeader.Insert(true);// To allow the data to be inserted in sales header
                    SalesHeader.Validate("Sell-to Customer No.", StgSalesTable."Sell-to Customer No.");
                    SalesHeader.Validate("Location Code", StgSalesTable."Location Code");
                    SalesHeader.Modify(true);
                    LastCustomerNo := StgSalesTable."Sell-to Customer No.";
                end;

                Clear(SalesLine);
                SalesLine.Init();
                SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                SalesLine.SetRange("Document No.", SalesHeader."No.");

                SalesLine."Document Type" := SalesHeader."Document Type";
                SalesLine."Document No." := SalesHeader."No.";// To link it with sales header

                if SalesLine.FindLast() then
                    SalesLine."Line No." := SalesLine."Line No." + 10000
                else
                    SalesLine."Line No." := 10000;

                SalesLine.Insert(true);
                case StgSalesTable.Type of
                    StgSalesTable.Type::Item:
                        SalesLine.validate(Type, SalesLine.Type::Item);

                    StgSalesTable.Type::GLAccount:
                        SalesLine.validate(Type, SalesLine.Type::"G/L Account");

                    StgSalesTable.Type::Comment:
                        SalesLine.validate(Type, SalesLine.Type::" ");

                    StgSalesTable.Type::Resource:
                        SalesLine.validate(Type, SalesLine.Type::Resource);

                    StgSalesTable.Type::FixedAsset:
                        SalesLine.validate(Type, SalesLine.Type::"Fixed Asset");

                    StgSalesTable.Type::Charge:
                        SalesLine.validate(Type, SalesLine.Type::"Charge (Item)");
                end;

                SalesLine.Validate("No.", StgSalesTable."Type No.");
                SalesLine.Validate(Quantity, StgSalesTable."Quantity");
                SalesLine.Validate("Unit Price", StgSalesTable."Unit Price");
                SalesLine.Validate("Location Code", StgSalesTable."Line Location Code");
                SalesLine.Modify(true);
                Message('Order=%1 Line=%2', SalesLine."Document No.", SalesLine."Line No.");

                StgSalesTable."Sales Order No." := SalesHeader."No.";
                StgSalesTable.Status := StgSalesTable.Status::Created;
                StgSalesTable.Modify(true);
            until StgSalesTable.Next() = 0;
    end;
}
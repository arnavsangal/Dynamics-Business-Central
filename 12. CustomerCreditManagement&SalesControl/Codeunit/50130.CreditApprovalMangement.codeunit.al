codeunit 50130 "Credit Approval Management"
{
    procedure CheckCustomerCredit(
    Customer: Record Customer;
    DocumentAmount: Decimal
    ): Boolean
    begin
        Customer.CalcFields("Balance (LCY)");
        exit(Customer."Credit Limit (LCY)" >= Customer."Balance (LCY)" + DocumentAmount);
    end;

    procedure CreateCreditApprovalRequest(
        Customer: Record Customer;
        SalesHeader: Record "Sales Header"
    )
    var
        SaleLine: Record "Sales Line";
        CreditApprovalEntry: Record "Credit Approval Entry";
    begin
        //SaleLine.Get(SalesHeader.Do)
        Clear(CreditApprovalEntry);
        CreditApprovalEntry.Init();
        SalesHeader.CalcFields(Amount);
        CreditApprovalEntry.Validate(CreditApprovalEntry."Customer No.", Customer."No.");
        CreditApprovalEntry.Validate(CreditApprovalEntry."Requested Amount", SalesHeader.Amount);
        CreditApprovalEntry.Validate(Status, CreditApprovalEntry.Status::Pending);
        CreditApprovalEntry.Validate("Document Type", SalesHeader."Document Type");
        CreditApprovalEntry.Validate("Document No.", SalesHeader."No.");
        CreditApprovalEntry.Validate("Requested DateTime", CurrentDateTime());
        CreditApprovalEntry.Insert(true);
    end;

    procedure ApproveCreditRequest(EntryNo: Integer)
    var
        CreditApprovalEntry: Record "Credit Approval Entry";
        Salesheader: Record "Sales Header";
        SalesPost: Codeunit "Sales-Post";
    begin
        if CreditApprovalEntry.Get(EntryNo) then begin

            if CreditApprovalEntry.Status <> CreditApprovalEntry.Status::Pending then
                Error('Only pending requests can be approved.')
            else begin
                CreditApprovalEntry.Validate(Status, CreditApprovalEntry.Status::Approved);
                CreditApprovalEntry.Validate("Approved DateTime", CurrentDateTime());
                CreditApprovalEntry.Modify(true);

                Salesheader.Get(CreditApprovalEntry."Document Type", CreditApprovalEntry."Document No.");
                SalesPost.Run(Salesheader);
            end;
        end
        else
            Error('Invalid Approval Entry');
    end;

    procedure RejectCreditRequest(EntryNo: Integer)
    var
        CreditApprovalEntry: Record "Credit Approval Entry";
    begin
        if CreditApprovalEntry.Get(EntryNo) then begin
            CreditApprovalEntry.Validate(Status, CreditApprovalEntry.Status::Rejected);
            CreditApprovalEntry.Modify(true);
        end
        else
            Error('Invalid Approval Entry');
    end;
}
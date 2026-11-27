codeunit 50102 "Validate Gen Jnl Staging"
{
    procedure ValidateStagingData(var StagingTable: Record "Gen Jnl Import Staging"): Boolean
    var
        GLAccount: Record "G/L Account";
        DimensionValue: Record "Dimension Value";
        GenJnlDocType: Enum "Gen. Journal Document Type";
    begin
        Clear(StagingTable."Error Message");

        // Tx Date
        if StagingTable."Tx Date" = 0D then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Transaction Date is required';
            exit(false);
        end;

        //Doctype
        if StagingTable."Document Type" = '' then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Document Type is required';
            exit(false);
        end;

        if not Evaluate(GenJnlDocType, StagingTable."Document Type") then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := StrSubstNo('Invalid Document Type: %1', StagingTable."Document Type");
            exit(false);
        end;


        // Account
        if StagingTable.Account = '' then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Account is required';
            exit(false);
        end;

        if not GLAccount.Get(StagingTable.Account) then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Account does not exist';
            exit(false);
        end;

        // Amount
        if StagingTable.Amount = 0 then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Amount cannot be zero';
            exit(false);
        end;

        // if StagingTable."Is Debit" then
        //     StagingTable.Validate(StagingTable.Amount, -Abs(StagingTable.Amount))
        // else
        //     StagingTable.Validate(StagingTable.Amount, Abs(StagingTable.Amount));

        //Project (Dimmension)
        if StagingTable.Project = '' then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Dimension value was empty.';
            exit(false);
        end;

        if StagingTable.Project <> '' then
            DimensionValue.Reset();
        //DimensionValue is comment out as this particular dimesion is not available in my env
        //DimensionValue.SetRange("Dimension Code", 'MAIN DIMENSION');
        DimensionValue.SetRange(Code, StagingTable.Project);

        if not DimensionValue.FindFirst() then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Dimension value was not found for dimension "MAIN DIMENSION".';
            exit(false);
        end;
        if DimensionValue.Blocked then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Dimension value for dimension "MAIN DIMENSION" is blocked.';
            exit(false);
        end;

        // Tax Account
        if StagingTable."Tax Account" <> '' then
            if not GLAccount.Get(StagingTable."Tax Account") then begin
                StagingTable.Status := StagingTable.Status::Error;
                StagingTable."Error Message" := 'Tax Account does not exist';
                exit(false);
            end;

        // Tax Amount
        if StagingTable."Tax Amount" < 0 then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Tax Amount cannot be negative';
            exit(false);
        end;

        // Description
        if StagingTable.Description = '' then begin
            StagingTable.Status := StagingTable.Status::Error;
            StagingTable."Error Message" := 'Description is required';
            exit(false);
        end;

        exit(true);
    end;
}
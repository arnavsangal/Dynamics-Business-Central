codeunit 60302 "Validate Sales Staging Data"
{
    procedure validateStgSales(
        var StgSales: Record "Sales Staging Table"
    ): Boolean
    var
        Customer: Record Customer;
        Location: Record Location;
        ItemType: Record Item;
        GLAccountType: Record "G/L Account";
        CommentType: Record "Standard Text";
        ResourceType: Record Resource;
        FixedAssetType: Record "Fixed Asset";
        ChargeType: Record "Item Charge";
        AllocationAccountType: Record "Allocation Account";

    begin

        if not Customer.Get(StgSales."Sell-to Customer No.") then begin // Customer No.
            StgSales.Status := StgSales.Status::"Error";
            StgSales.Error := 'Customer No. is not Valid';
            exit(false);
        end;

        if not Location.Get(StgSales."Location Code") then begin// Location Code
            StgSales.Status := StgSales.Status::"Error";
            StgSales.Error := 'Location Code is not Valid';
            exit(false);
        end;

        if not Location.Get(StgSales."Line Location Code") then begin // Line Location Code
            StgSales.Status := StgSales.Status::"Error";
            StgSales.Error := 'Location Code is not Valid';
            exit(false);
        end;


        case StgSales.Type of  // Type No.
            StgSales.Type::Item:
                begin
                    If not ItemType.get(StgSales."Type No.") then begin
                        StgSales.Status := StgSales.Status::Error;
                        StgSales.Error := 'Invalid Line Number';
                        exit(false);
                    end;
                end;

            StgSales.Type::GLAccount:
                begin
                    if not GLAccountType.get(StgSales."Type No.") then begin
                        StgSales.Status := StgSales.Status::Error;
                        StgSales.Error := 'Invalid Line Number';
                        exit(false);
                    end;
                end;

            StgSales.Type::Comment:
                begin
                    if not CommentType.get(StgSales."Type No.") then begin
                        StgSales.Status := StgSales.Status::Error;
                        StgSales.Error := 'Invalid Line Number';
                        exit(false);
                    end;
                end;

            StgSales.Type::Resource:
                begin
                    if not ResourceType.get(StgSales."Type No.") then begin
                        StgSales.Status := StgSales.Status::Error;
                        StgSales.Error := 'Invalid Line Number';
                        exit(false);
                    end;
                end;

            StgSales.Type::FixedAsset:
                begin
                    if not FixedAssetType.get(StgSales."Type No.") then begin
                        StgSales.Status := StgSales.Status::Error;
                        StgSales.Error := 'Invalid Line Number';
                        exit(false);
                    end;
                end;

            StgSales.Type::Charge:
                begin
                    if not ChargeType.get(StgSales."Type No.") then begin
                        StgSales.Status := StgSales.Status::Error;
                        StgSales.Error := 'Invalid Line Number';
                        exit(false);
                    end;
                end;

            StgSales.Type::AllocationAccount:
                begin
                    if not AllocationAccountType.get(StgSales."Type No.") then begin
                        StgSales.Status := StgSales.Status::Error;
                        StgSales.Error := 'Invalid Line Number';
                        exit(false);
                    end;
                end;
        end;
        exit(true);
    end;
}
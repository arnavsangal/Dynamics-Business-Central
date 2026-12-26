pageextension 50501 FixedAssetListExt extends "Fixed Asset List"
{
    layout
    {
        addafter("FA Location Code")
        {
            field(BookValue; BookValue)
            {
                ApplicationArea = FixedAssets;
                Caption = 'Book Value';
            }
            field(DepreciationStartingDate; DepreciationStartingDate)
            {
                ApplicationArea = FixedAssets;
                Caption = 'Depreciation Starting Date';
            }
        }
    }

    var
        DepreciationStartingDate: Date;
        BookValue: Decimal;
        FADepreciation: Record "FA Depreciation Book";

    trigger OnAfterGetRecord()
    begin
        Clear(DepreciationStartingDate);
        Clear(BookValue);
        if FADepreciation.Get(Rec."No.", 'Company') then begin
            FADepreciation.CalcFields("Book Value");

            DepreciationStartingDate := FADepreciation."Depreciation Starting Date";
            BookValue := FADepreciation."Book Value";
        end;
    end;
}
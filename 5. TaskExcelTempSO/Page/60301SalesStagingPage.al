page 60301 "Sales Staging Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Tasks;
    SourceTable = "Sales Staging Table";
    Caption = 'Sales Staging Page';

    layout
    {
        area(Content)
        {
            repeater(genral)
            {
                field("No."; Rec."No.")//Auto Generated
                {
                    ApplicationArea = All;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")// Sales Header
                {
                    ApplicationArea = All;

                }
                field("Posting Date"; Rec."Posting Date") // Sales Header
                {
                    ApplicationArea = All;

                }
                field("Location Code"; Rec."Location Code") // Sales Header
                {
                    ApplicationArea = All;

                }
                field("Type"; Rec."Type")// Type is a option in Actual data base need to check how to handle it 
                {
                    ApplicationArea = All;

                }
                field("Type No."; Rec."Type No.")
                {
                    ApplicationArea = All;

                }
                field("Quantity"; Rec."Quantity")
                {
                    ApplicationArea = All;

                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;

                }
                field("Line Location Code"; Rec."Line Location Code")// Must override the Location Code form header 
                {
                    ApplicationArea = All;

                }
                field("Status"; Rec."Status")// Self Created enum
                {
                    ApplicationArea = All;

                }
                field("Error"; Rec."Error")
                {
                    ApplicationArea = All;

                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ImportFromExcel)
            {
                Caption = 'Import From Excel';
                Promoted = True;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ImportExcelData: Codeunit "Import Excel Data";
                    TempExcelBuffer: Record "Excel Buffer" temporary;
                    FileName: Text;
                    InStr: InStream;
                    SheetName: Text;
                begin
                    ImportExcelData.ImportExcelData(TempExcelBuffer,
                    FileName,
                    InStr,
                    SheetName);
                    ImportExcelData.MappingToSalesStaging(TempExcelBuffer);
                    // if ImportExcelData.MappingToSalesStaging(TempExcelBuffer) then
                    //     Message('Import Sucessful')
                    // else
                    //     Error('Import Failed');
                end;
            }
            action(Validate)
            {
                Caption = 'Validate';
                Promoted = True;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ValidateExcelData: Codeunit "Validate Sales Staging Data";
                begin
                    if Rec.FindSet() then
                        repeat
                            if ValidateExcelData.validateStgSales(Rec) then begin
                                Rec.Status := Rec.Status::Validated;
                                Rec."Error" := '';
                            end;
                            Rec.Modify(true);
                        until Rec.Next() = 0;
                    Message('Validation Completed');
                end;
            }
            action(CopyToSalesOrder)
            {
                Caption = 'Copy To Sales Order';
                Promoted = True;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    CopyData: Codeunit "Copy Data to Sales Order";
                begin
                    CopyData.CopyDataToSalesOrder();
                    Message('Sales Orders created successfully.');
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.SetFilter(Status, '<>%1', Rec.Status::Created);
    end;
}
report 50801 "Learn Trigger"
{
    Caption = 'Learn Trigger';
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = "Learn_Trigger.RDLC";
    ApplicationArea = All;

    dataset
    {
        dataitem(Customer; Customer)
        {
            trigger OnPreDataItem()
            begin
                Message('Pre Data Item');
                SetRange("No.", '1001', '1008');
                //Can Be Used to Apply Filter 
            end;

            trigger OnAfterGetRecord()
            begin
                Message('After Get Record %1', "No.");
                //Calculations, Set Varaible value
            end;

            trigger OnPostDataItem()
            begin
                Message('Post Data Item');
                //Used for cleanup like removing filters and clearing record or Modify 
            end;
        }
    }
    rendering
    {
        layout("Learn_Trigger.RDLC")
        {
            Type = RDLC;
            LayoutFile = './ReportLayouts/Learn_Trigger.RDLC';
            Caption = 'Learn Triggers';
        }
    }
    trigger OnInitReport()
    begin
        Message('Init Report');
        // All the Processes need to be done On the initialization of report to be done majorly set default varaible
    end;

    trigger OnPreReport()
    begin
        Message('On Pre Report');
        // Used to get the record which stays same through out the report Like CompanyInfo
    end;
    //trigger OnPreRendering(var RenderingPayload: JsonObject)
    trigger OnPostReport()
    begin
        Message(('On Post Report'));
        // Used to Clean up record and clear them also for total calculation
    end;


}
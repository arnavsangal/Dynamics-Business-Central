report 60201 CustomerFollowUpReport
{
    Caption = 'Customer Folllow-Up Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = CustomerFollowUpReportLayout;
    dataset
    {
        dataitem(Customer; "Customer")
        {
            RequestFilterFields =
            "Follow Up Status",
            "Follow Up Priority",
            "Next Follow Up Date";
            column(CustomerNo; "No.")
            {

            }
            column(CustomerName; "Name")
            {

            }
            column(PhoneNo; "Phone No.")
            {

            }
            column(Email; "E-Mail")
            {

            }
            column(FollowUpStatus; "Follow Up Status")
            {

            }
            column(FollowUpPriority; "Follow Up Priority")
            {

            }
            column(NextFollowUpDate; "Next Follow Up Date")
            {

            }
            column(LastFollowUpDate; "Last Follow Up Date")
            {

            }
            column(Follow_Up_Notes; "Follow Up Notes")
            {

            }
        }
    }
    rendering
    {
        layout(CustomerFollowUpReportLayout)
        {
            Type = RDLC;
            LayoutFile = 'ReportLayout/CustomerFollowUpReport.RDLC';
            Caption = 'Customer Follow Up Report';
        }
    }
}
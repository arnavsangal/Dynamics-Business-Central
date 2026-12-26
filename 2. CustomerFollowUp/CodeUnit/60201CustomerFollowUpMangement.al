codeunit 60201 CustomerFollowUpMangement
{
    procedure ChangeFollowUpStatus(
        NewFollowUpStatus: Enum FollowUpStatus;
        var Customer: Record "Customer"
    ): Boolean
    begin
        if Customer."Follow Up Status" <> NewFollowUpStatus then begin
            Customer.validate(
                "Follow Up Status",
                NewFollowUpStatus);
            Customer.Modify(true);
            exit(true);
        end;
        exit(false);
    end;


    procedure GetOverDueFollowUp(
        var Customer: Record "Customer"
    )
    begin
        Customer.Reset();
        Customer.SetFilter(
            "Next Follow Up Date",
            '<Today');
        Customer.SetFilter(
            "Follow Up Status",
            '<>%1',
            FollowUpStatus::Completed);
    end;
}

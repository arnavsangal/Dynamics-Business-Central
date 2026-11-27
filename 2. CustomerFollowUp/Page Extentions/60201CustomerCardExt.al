pageextension 60201 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addafter("Address & Contact")
        {
            group(FollowUpInformation)
            {
                Caption = 'Follow-Up Information';
                field("Follow Up Status"; Rec."Follow Up Status")
                {
                    ApplicationArea = All;
                }
                field("Follow Up Priority"; Rec."Follow Up Priority")
                {
                    ApplicationArea = All;
                }
                field("Next Follow Up Date"; Rec."Next Follow Up Date")
                {
                    ApplicationArea = All;
                }
                field("Last Follow Up Date"; Rec."Last Follow Up Date")
                {
                    ApplicationArea = All;
                }
                field("Follow Up Notes"; Rec."Follow Up Notes")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
            }
        }
    }
    actions
    {
        addlast(processing)
        {
            action(MarkFollowUpCompleted)
            {
                Caption = 'Mark Follow-Up Completed';
                ApplicationArea = All;

                trigger OnAction()
                var
                    CustomerFollowUpManagement: Codeunit CustomerFollowUpMangement;
                begin

                    if CustomerFollowUpManagement.ChangeFollowUpStatus(
                    FollowUpStatus::Completed,
                    Rec) then begin
                        Rec."Last Follow Up Date" := Today();
                        Rec.Modify();
                        Message('Customer Follow up Status Updated to Complete');
                    end
                    else
                        Message('Customer Follow up is already completed');
                end;
            }

            action(ScheduleFollowUp)
            {
                Caption = 'Schedule Follow Up';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    if (Rec."Next Follow Up Date" = 0D) then begin
                        Rec."Next Follow Up Date" := Today();
                        Rec.Modify();
                    end
                    else
                        Message('Follow up Date already exist');
                end;
            }

        }
    }
}
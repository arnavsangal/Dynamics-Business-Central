enum 50101 "Gen Jnl Import Status"
{
    Extensible = true;
    Caption = 'Gen. Journal Import Status';

    value(0; New)
    {
        Caption = 'New';
    }

    value(1; Validated)
    {
        Caption = 'Validated';
    }

    value(2; Processed)
    {
        Caption = 'Processed';
    }

    value(3; Error)
    {
        Caption = 'Error';
    }
}
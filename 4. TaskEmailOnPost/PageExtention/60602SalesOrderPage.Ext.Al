pageextension 60602 SalesOrderLisPage extends "Sales Order"
{
    actions
    {
        modify(Post)
        {
            trigger OnAfterAction()
            var
                EmailMan: Codeunit "Email Mangement";
            begin
                EmailMan.EmailMessage(Rec);
            end;
        }
    }
}
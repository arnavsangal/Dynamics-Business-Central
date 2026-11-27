reportextension 50804 "Rept. Ext. Purch. Inv" extends "Purchase - Invoice"
{
    dataset
    {
        add("Purch. Inv. Header")
        {
            column(CompanyInfoFax; CompanyInfo."Fax No.")
            {
            }
            column(VenderContact; "Buy-from Contact")
            {

            }
        }
    }
    requestpage
    {
    }

    rendering
    {
        layout("Ext_PuschaseOrder_DS.rdlc")
        {
            Type = RDLC;
            LayoutFile = './PurchaseReportDs/Ext_PuschaseInvoice_DS.rdlc';
        }
    }
}
page 52001 "Customer Staging API Page"
{

    APIVersion = 'v2.0';
    EntityCaption = 'Customer Creation';
    EntitySetCaption = 'Customer Creation';
    ChangeTrackingAllowed = true;
    DelayedInsert = true;
    EntityName = 'customerCreation';
    EntitySetName = 'customerCreation';
    ODataKeyFields = SystemId;

    PageType = API;
    APIPublisher = 'dynamicssquare';
    APIGroup = 'demo';
    SourceTable = "Customer Staging";
    Extensible = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                // field("Number"; Rec."No.")
                // {
                //     Caption = 'No.';
                // }
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                    Editable = false;
                }
                field(Name; Rec.Name)
                {
                    Caption = 'Name';
                }
            }
        }
    }
}

// POST https://api.businesscentral.dynamics.com/v2.0/<environmentName>/api/bctech/demo/v1.0/companies(<company id>)/carBrands

// {
//     "name": "CARBRAND1",
//     "description": "Car Brand 1",
//     "country": "Italy"
// }
// https://localhost:7049/BC280/v2.0/dynamicssquare/api/demo/v1.0/companies(e35c546f-ff37-f111-9f25-7ced8dad0196)/customerCreations

// http://localhost:7049/BC280/api/dynamicssquare/demo/v1.0/companies(e35c546f-ff37-f111-9f25-7ced8dad0196)/customerCreations
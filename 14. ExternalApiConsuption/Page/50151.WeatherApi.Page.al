page 50151 "Weather Api"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Weather Api Table";

    layout
    {
        area(Content)
        {
            repeater(Genral)
            {
                field(Id; Rec.Id)
                {

                }
                field(Temp; Rec.Temp)
                {

                }
                field(Date; Rec.Date)
                {

                }
                field(Time; Rec.Time)
                {

                }
                field(CoditionCode; Rec.ConditionCode)
                {

                }
                field(Description; Rec.Description)
                {

                }
                field(Currently; Rec.Currently)
                {

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CallData)
            {
                Caption = 'Call Weather Data';
                trigger OnAction()
                var
                    WeatherApiCall: Codeunit "Weather Api";
                begin
                    WeatherApiCall.MapWeatherApi();
                end;
            }
        }
    }

    var
        myInt: Integer;
}
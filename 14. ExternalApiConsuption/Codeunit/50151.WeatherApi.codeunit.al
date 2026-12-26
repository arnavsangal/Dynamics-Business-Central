codeunit 50151 "Weather Api"
{
    trigger OnRun()
    begin

    end;

    procedure MapWeatherApi()
    var
        ApiKey: Text;
        Client: HttpClient;
        Response: HttpResponseMessage;
        ResponseText: Text;
        Content: HttpContent;
        JsonObj: JsonObject;
        ResultObj: JsonObject;
        JsonToken: JsonToken;
        WeatherRec: Record "Weather Api Table";
        DateText: Text;
        TimeText: Text;
    begin
        ApiKey := 'suachave';
        Client.Get('https://api.hgbrasil.com/weather?key=' + ApiKey, Response);
        if not Response.IsSuccessStatusCode() then
            Error('Request Failed')
        else
            Response.Content.ReadAs(ResponseText);

        JsonObj.ReadFrom(ResponseText);

        if JsonObj.get('results', JsonToken) then
            ResultObj := JsonToken.AsObject();

        Clear(WeatherRec);
        WeatherRec.Init();

        If ResultObj.get('temp', JsonToken) then
            WeatherRec.Temp := JsonToken.AsValue().AsDecimal();

        If ResultObj.get('date', JsonToken) then
            WeatherRec.Date := JsonToken.AsValue().AsText();

        // if not Evaluate(WeatherRec.Date, DateText) then
        //     Error('Invalid Date');

        If ResultObj.get('time', JsonToken) then
            WeatherRec.Time := JsonToken.AsValue().AsText();

        // if not Evaluate(WeatherRec.Time, TimeText) then
        //     Error('Invalid Time');

        If ResultObj.get('condition_code', JsonToken) then
            WeatherRec.ConditionCode := JsonToken.AsValue().AsCode();

        If ResultObj.get('description', JsonToken) then
            WeatherRec.Description := JsonToken.AsValue().AsText();

        If ResultObj.get('currently', JsonToken) then
            WeatherRec.Currently := JsonToken.AsValue().AsText();

        WeatherRec.Insert(true);
        //      "temp": 22,
        // "date": "2026-11-22",
        // "time": "23:22",
        // "condition_code": "27",
        // "description": "Clear",
        // "currently": "night",
    end;


}
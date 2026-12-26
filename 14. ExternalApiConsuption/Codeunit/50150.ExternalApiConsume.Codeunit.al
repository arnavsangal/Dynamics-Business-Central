codeunit 50150 "External Api Consume"
{
    procedure ExternalApi()
    var
        Client: HttpClient;
        Response: HttpResponseMessage;
        Content: HttpContent;
        ResponseText: Text;
        JsonArr: JsonArray;
        JsonObj: JsonObject;
        AddressObj: JsonObject;
        CompanyObj: JsonObject;
        JsonToken: JsonToken;
        ExternalUser: Record "API User";
        i: Integer;
    begin
        Client.get('https://jsonplaceholder.typicode.com/users', Response);
        If Response.IsSuccessStatusCode() then
            Response.Content.ReadAs(ResponseText);
        JsonArr.ReadFrom(ResponseText);

        for i := 0 to JsonArr.Count() - 1 do begin
            JsonArr.Get(i, JsonToken);
            JsonObj := JsonToken.AsObject();

            Clear(ExternalUser);
            ExternalUser.Init();

            if JsonObj.Get('id', JsonToken) then
                ExternalUser.ID := JsonToken.AsValue().AsInteger();

            if JsonObj.Get('name', JsonToken) then
                ExternalUser.Name := JsonToken.AsValue().AsText();

            if JsonObj.Get('username', JsonToken) then
                ExternalUser.Username := JsonToken.AsValue().AsText();

            if JsonObj.Get('email', JsonToken) then
                ExternalUser.Email := JsonToken.AsValue().AsText();

            if JsonObj.Get('address', JsonToken) then begin
                AddressObj := JsonToken.AsObject();
                GetAddress(ExternalUser, AddressObj);
            end;



            ExternalUser.Insert(true);
        end;

    end;

    local procedure GetAddress(
        var ExternalUser: Record "API User";
        AddressObj: JsonObject)
    var
        JsonToken: JsonToken;
        GeoObj: JsonObject;
    begin
        if AddressObj.Get('street', JsonToken) then
            ExternalUser.Street := JsonToken.AsValue().AsText();

        if AddressObj.Get('city', JsonToken) then
            ExternalUser.City := JsonToken.AsValue().AsText();

        if AddressObj.Get('zipcode', JsonToken) then
            ExternalUser."Zip Code" := JsonToken.AsValue().AsCode();

        if AddressObj.Get('geo', JsonToken) then begin
            GeoObj := JsonToken.AsObject();
            GetGeo(ExternalUser, GeoObj);
        end;
    end;

    local procedure GetGeo(
        var ExternalUser: Record "API User";
        GeoObj: JsonObject)
    var
        JsonToken: JsonToken;
    begin
        if GeoObj.get('lat', JsonToken) then
            ExternalUser.Latitude := JsonToken.AsValue().AsDecimal();

        if GeoObj.get('lng', JsonToken) then
            ExternalUser.Longitude := JsonToken.AsValue().AsDecimal();
    end;

    // local procedure GetCompany(
    //     var ExternalUser: Record "API User";
    //     CompanyObj: JsonObject)
    // var
    //     JsonToken: JsonToken;
    // begin
    //     if CompanyObj.get('lat', JsonToken) then
    //         ExternalUser.Latitude := JsonToken.AsValue().AsDecimal();

    //     if CompanyObj.get('lng', JsonToken) then
    //         ExternalUser.Longitude := JsonToken.AsValue().AsDecimal();
    // end;
}
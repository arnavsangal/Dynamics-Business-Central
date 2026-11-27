codeunit 50160 "OAuth Management"
{
    trigger OnRun()
    begin

    end;

    procedure GetAccessToken(): Text
    var
        ApiSetup: Record "Api Setup Table";
    begin
        ApiSetup.FindFirst();

        if isTokenExpired(ApiSetup) then begin
            exit(RequestNewToken())
        end
        else
            exit(GetCachedToken());
    end;

    procedure GetCachedToken(): Text
    var
        ApiSetup: Record "Api Setup Table";
    begin
        ApiSetup.FindFirst();
        exit(ApiSetup."Access Token");
    end;

    procedure RequestNewToken(): Text
    var
        ApiSetup: Record "Api Setup Table";
        Client: HttpClient;
        Content: HttpContent;
        Response: HttpResponseMessage;
        ResponseText: Text;
        RequestText: Text;
        JsonObj: JsonObject;
        JsonToken: JsonToken;
        Headers: HttpHeaders;
        AccessToken: Text;
        ExpTime: Integer;
    begin
        ApiSetup.FindFirst();

        RequestText :=
        'grant_type=client_credentials' +
        '&client_id=' + ApiSetup."Client ID" +
        '&client_secret=' + ApiSetup."Client Secret" +
        '&scope=' + ApiSetup.Scope;

        Content.WriteFrom(RequestText);
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/x-www-form-urlencoded');

        Client.Post(ApiSetup."Token End Point", Content, Response);// Get not used because OAuth 2.0 expects Post 

        if not Response.IsSuccessStatusCode() then
            Error('OAuth request failed. Status Code %1', Response.HttpStatusCode());
        Response.Content.ReadAs(ResponseText);

        JsonObj.ReadFrom(ResponseText);

        if JsonObj.Get('expires_in', JsonToken) then
            ExpTime := JsonToken.AsValue().AsInteger();

        if JsonObj.Get('access_token', JsonToken) then begin
            AccessToken := JsonToken.AsValue().AsText();
            StoreToken(AccessToken, ExpTime);
            exit(AccessToken);
        end;


        Error('Access Token Not found');
    end;

    procedure IsTokenExpired(
        var ApiSetup: Record "Api Setup Table"
    ): Boolean
    begin
        if ApiSetup."Token Expiry" = 0DT then
            exit(true);
        exit(ApiSetup."Token Expiry" <= System.CurrentDateTime());
    end;

    procedure StoreToken(
        var AccessToken: Text;
        var ExpTime: Integer
    )
    var
        ApiSetup: Record "Api Setup Table";
        ExpDateTime: DateTime;
    begin
        ApiSetup.FindFirst();
        ApiSetup.Validate("Access Token", AccessToken);
        ExpDateTime := CurrentDateTime() + ((ExpTime - 300) * 1000);

        ApiSetup.Validate("Token Expiry", ExpDateTime);

        ApiSetup."Last Token Refresh" := CurrentDateTime();
        ApiSetup.Modify(true);
    end;
}
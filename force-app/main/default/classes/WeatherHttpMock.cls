public class WeatherHttpMock implements HttpCalloutMock {
    
    public HttpResponse respond(HttpRequest req){
        StaticResource resource = [Select Body From StaticResource Where Name = 'MockWeatherResponse'];
        string jsonResponse = resource.Body.toString();
        HttpResponse res = new HttpResponse();
        res.setBody(jsonResponse);
        //res.setBody('{"temprature":"20","condition":"sunny"}');
        res.setStatusCode(200);
        return res;
    }

}
public class WeatherService {
		
    public static string getWeather(){
        
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndPoint('');
        req.setMethod('GET');
        HttpResponse res = http.send(req);
        return res.getBody();
    }
}
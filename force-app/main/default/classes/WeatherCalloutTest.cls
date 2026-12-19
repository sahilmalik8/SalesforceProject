@isTest
public class WeatherCalloutTest {
    
@isTest
    static void testService(){
        
       Test.setMock(HttpCalloutMock.class, new WeatherHttpMock());
        
        String result = WeatherService.getWeather();
        
        System.assert(result.contains('28'));
    }
    

}
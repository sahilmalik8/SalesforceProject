@RestResource(urlMapping='/JWTHIT/*')
global class HandleJWTReq {

    
    @HttpGet
    global static Account getAcc(){
        RestRequest req = RestContext.request;
        Id accId = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);
        List<Account> acc = [Select Id, Name, (Select Id, LastName From Contacts) From Account where Id =: accId Limit 1];
        return acc[0];
    }
    
}
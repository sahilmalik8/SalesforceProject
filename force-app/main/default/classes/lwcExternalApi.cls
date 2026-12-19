public with sharing class lwcExternalApi {
    private string issName;
    private string audName;
    private string subName;
    private string certName;
    public lwcExternalApi(string issName, string subName, string audName) {
        this.issName = issName;
        this.audName = audName;
        this.subName = certName;
    }

    public List<WrapperData> callApi(){

        List<WrapperData> responseData = new List<WrapperData>();

        try{
            Auth.jwt jwt = new Auth.jwt();
            // jwt.iss(issName);
            // jwt.aud(audName);
            // jwt.sub(subName);

            Auth.jws jws = new Auth.jws(jwt,certName);

            string token = '';
        }catch (Exception e){
            system.debug(e.getMessage());
        }

        return responseData;

    }


    class WrapperData{

        @AuraEnabled
        public string name;
        @AuraEnabled
        public string type;
        @AuraEnabled
        public string industry;
        @AuraEnabled
        public string phone;
        
    }
}
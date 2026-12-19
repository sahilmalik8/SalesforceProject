public class QueryManager {
    
    private static List<String> getStandardFields(){
        return new List<String>{
            	'Id',
                'Name',
                'AnnualRevenue'
        };
    }
	@AuraEnabled(cacheable=true)    
    public static List<Account> getAccountById(){
        return Database.query(
            'Select ' + string.join(getStandardFields(),',') +' ' + 
        	'From Account ' +
        	'WITH USER_MODE'
        );
    }
    
    @AuraEnabled
    public static void updateAccs(List<Account> accs){
        if(!accs.isEmpty()){
            update accs;
        }
    }
    
    

}
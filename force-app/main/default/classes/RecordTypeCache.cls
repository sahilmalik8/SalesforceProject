public class RecordTypeCache {
    
    //1. Static variable to hold the single instance of the class.
    private static RecordTypeCache instance = null;
    
    //2. map collection to hold the values for caching
    private Map<String, Id> accountRecordTypes;
    private string sampleData = '';
    
    //3. Private constructor to stop external initialization, stop 'new' keyword for external instance. 
    private RecordTypeCache(){
        
        accountRecordTypes = new Map<String, Id>();
        
        //4. Store key values to store for cache
        for(RecordType rt : [Select Id, DeveloperName From RecordType where SObjectType = 'Account']){
            system.debug(rt.DeveloperName +': '+ rt.Id);
            accountRecordTypes.put(rt.DeveloperName, rt.Id);
        }
    }
    
    
    //5. First public method to find instance if present give old  or create new instanc. ## will be ussed in required class.
    public static RecordTypeCache getInstance(){
        
        if(instance == null){
            instance = new RecordTypeCache();
        }
        
        return instance;
    }
    
    
    //6. On top of class.getInstance() add this method passing key to get value.
    public Id getAccountRecordTypeId(string developerName){
        return accountRecordTypes.get(developerName);
    }
    
    public void addData(string data){
        this.sampleData = data;
    }
    
    public string getData(){
        return this.sampleData;
    }
    
   
		//7.Add on variables and methods to store more varaible.
		// ref.. RecordTypeCache.getInstance().getAccountRecordTypeId('Partner_Account');
    

}
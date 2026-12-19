public with sharing class DataBank {
    
    @AuraEnabled(cacheable=true)
    public static List<Contact> getContact(Integer pageSize, string lastId, boolean next){
        try{
            if(next){
                return [Select Id, LastName, Phone, Email From Contact where Id > :lastId Limit :pageSize];
            } else {
                return [Select Id, LastName, Phone, Email From Contact where Id < :lastId Limit :pageSize];
            }
        } catch(Exception e){
            throw new AuraHandledException('Error fetching contacts:'+e.getMessage());
        }
    }
}
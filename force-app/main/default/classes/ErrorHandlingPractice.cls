public with sharing class ErrorHandlingPractice {
    
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccount(string name){
        try{
            List<Account> pj = new List<Account>();
            pj = [Select Id, Name From Account where Name LIKE: name With SYSTEM_MODE];
            sObjectAccessDecision decision = Security.stripInaccessible(AccessType.READABLE,pj, false);
            return decision.getRecords();
        }catch(QueryException eq){
            throw new AuraHandledException('exceptionText:' + eq.getMessage());
        }
        
    }

    @AuraEnabled
    public static Id createRecord(){
        try {
            Project__c pj = new Project__c();
            pj.Name = 'P3';
            pj.Custom_1__c = 'QWERTY';
            pj.Custom_2__c = 22222;
            insert pj;
            return pj.Id;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}
public class AccountTriggerHelper {
    
    public static void executeInsertUndelete(Map<Id,Contact> newMap){       
        Set<Id> recIds = getAccountIds(newMap);
        ContactHelperService.updateCountContactOnAccount(recIds);
        ContactHelperService.createCaseForConvertedLead(newMap.KeySet());
        //List<Account> listAcc = [Select Id, Total_Contacts__c From Account where Id =:getAccountIds(newMap) For Update];
    }
    
    public static void executeUpdate(Map<Id,Contact> newMap, Map<Id,Contact> oldMap){
        Set<Id> accIds = getAccountIds(newMap,oldMap);
        ContactHelperService.updateCountContactOnAccount(accIds);
    }
    
    public static void executeDelete(Map<Id,Contact> oldMap){
        Set<Id> recIds = getAccountIds(oldMap);
        ContactHelperService.updateCountContactOnAccount(recIds);
    }
    
    
    
    public static Set<Id> getAccountIds(Map<Id,Contact> recMap){
        Set<Id> Ids = new Set<Id>();
        for(Contact obj: recMap.values()){
            Ids.add(obj.AccountId);
        }
        return Ids;
    }
    
    public static Set<Id> getAccountIds(Map<Id,Contact> newMap, Map<Id,Contact> oldMap){
        Set<Id> Ids = new Set<Id>();
        for(Contact newCon: newMap.values()){
            Contact oldCon = oldMap.get(newCon.Id);
            if(newCon.AccountId != oldCon.AccountId){
                Ids.add(newCon.AccountId);
                Ids.add(oldCon.AccountId);
            }
        }
        return Ids;
    }

}
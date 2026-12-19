public class ContactHelperService {
	
    public static void updateCountContactOnAccount(Set<Id> recIds){
        
        List<AggregateResult> result = [Select AccountId, count(Id) idCount From Contact 
                                  where AccountId = :recIds Group By AccountId];
        List<Account> listAccUpdate = new List<Account>();
        for(AggregateResult ar: result){
            Account a = new Account();
            a.Id = (Id)ar.get('AccountId');
            a.Total_Contacts__c = (Integer)ar.get('idCount');
            listAccUpdate.add(a);
        }
        
        if(!listAccUpdate.isEmpty()){
            update listAccUpdate;
        }
    }
    
    public static void createCaseForConvertedLead(Set<Id> recIds){
        	List<Case> casetoCreate = new List<Case>();
        	List<Lead> listLead = [Select Id, IsConverted, ConvertedContactId, ConvertedAccountId From Lead 
                               where ConvertedContactId IN :recIds AND isConverted = true];
        for(Lead ld: listLead){
            Case cs = new Case(ContactId = ld.ConvertedContactId, Subject = 'Welccome' );
            casetoCreate.add(cs);
        }
        
        insert casetoCreate;
    }
}
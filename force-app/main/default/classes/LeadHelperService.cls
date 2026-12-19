public class LeadHelperService {
    
    public Static void createCaseForContact(Set<Id> conId){
        
        List<Case> caseToCreate = new List<Case>();
        if(!conId.isEmpty()){
            for(Id cid: conId){
                Case c = new Case();
                c.ContactId = cid;
                c.Subject = 'Welcome Email';
                caseToCreate.add(c);
            }
            
            if(!caseToCreate.isEmpty()){
                insert caseToCreate;
            }
        }
    }
    
}
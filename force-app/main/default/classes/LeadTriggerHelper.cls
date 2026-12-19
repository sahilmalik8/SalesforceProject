public class LeadTriggerHelper {
	
    public static void executeIpdate(Map<Id,Lead> newMap, Map<Id,Lead> oldMap){
        Set<Id> conId = new Set<Id>();
        for(Lead l: newMap.values()){
            Lead oldLead = oldMap.get(l.Id);
            if(l.isConverted != oldLead.isConverted){
                conId.add(l.ConvertedContactId);
            }
        }
        LeadHelperService.createCaseForContact(conId);
    }
}
public class GovernorLimit {
    
    public static integer canQuery(){
        return Limits.getLimitQueries() - Limits.getQueries();
    }
    
    public static Map<Id, List<Contact>> mapContact(){
        Map<Id, List<Contact>> conMapAccId = new Map<Id,List<Contact>>();
        List<Contact> listCon = [Select Id, LastName, Phone, AccountId From Contact];
        for(Contact con: listCon){
            if(!conMapAccId.containsKey(con.AccountId)){
                conMapAccId.put(con.AccountId, new List<Contact>());
            }
            conMapAccId.get(con.AccountId).add(con);
        }
        return conMapAccId;
    }

}
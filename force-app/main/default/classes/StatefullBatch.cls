public class StatefullBatch implements Database.Batchable<sObject>, Database.Stateful, Database.AllowsCallouts {
	
   	integer totleAcc = 0;
    public Database.queryLocator start(Database.BatchableContext bc){
         string query = 'Select Id, Name From Account';
        return Database.getQueryLocator(query);
    }
    
    public void execute(Database.BatchableContext bc, List<Account> accList){
        for(Account a: accList){
            totleAcc++;
        }
    }
    
    public void finish(Database.BatchableContext bc){
        System.debug('Account Count: '+totleAcc);
    }
}
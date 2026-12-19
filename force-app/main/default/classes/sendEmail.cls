public with sharing class sendEmail {
    
    @AuraEnabled(cacheable=true)
    public static List<EmailTemplate> getEmailTemplate(){
        try {
            return [Select Id, Name, DeveloperName From EmailTemplate where DeveloperName = 'Practice' limit 1];
            
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static boolean sendEmailMessage(string message, string templateId){
        try {
            
            NotificationService ns = new EmailNotification();
            ns.sendNotification(message, templateId);

            return true;
            
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}
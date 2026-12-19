public with sharing class lwcEmailNotificationOne {
    
    @AuraEnabled(cacheable=true)
    public static List<EmailTemplate> getTemplateOptions(){
        try{
            return [Select Id, Name From EmailTemplate Where DeveloperName = 'Practice' Limit 1];
        } catch(Exception e){
            throw new AuraHandledException('Template Not Found' + e.getMessage());
        }
    }

    @AuraEnabled
    public static Boolean sendEmail(String subject, Id recordId, String templateId){
        try{
            Work__c record = [Select Id, Email__c from Work__c where Id = : recordId];
            List<Messaging.singleEmailMessage> emails = new List<Messaging.singleEmailMessage>();
            Messaging.singleEmailMessage email = Messaging.renderStoredEmailTemplate(templateId,null,record.Id);
            email.setToAddresses(new List<String>{record.Email__c});
            email.setSubject(subject);
            emails.add(email);
            Messaging.sendEmail(emails);
            return true;
        } catch(Exception e){
            throw new AuraHandledException('Email Not Sent:' + e.getMessage());
        }

    }
}
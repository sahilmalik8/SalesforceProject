public class EmailNotification implements NotificationService {

    Work__c rec = new Work__c();
    
    public void sendNotification(string message, work__c rec, string templateId) {
       // System.debug(message +':'+ recipient +':'+ subject);
            
            List<Messaging.singleEmailMessage> emails = new List<Messaging.singleEmailMessage>();
            Messaging.singleEmailMessage email = Messaging.renderStoredEmailTemplate(templateId,null,rec.Id);
            email.setToAddresses(new List<String>{rec.Email__c});
            email.setSubject(message);
            email.setTemplateId(templateId);
            emails.add(email);
            Messaging.sendEmail(emails);

        

    }

    public void sendNotification(string message, string templateId){
            this.rec = [Select Id, Email__c From Work__c limit 1];
            sendNotification(message,this.rec,templateId);
        }
}
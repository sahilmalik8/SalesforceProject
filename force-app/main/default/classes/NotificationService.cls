public interface  NotificationService {
    void sendNotification(string message, string templateId);
    void sendNotification(string message, work__c rec, string templateId);
}
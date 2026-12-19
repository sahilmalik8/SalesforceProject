public  class SmsNotification implements NotificationService {
    public void sendNotification(string message, string recipient) {
         System.debug(message +':'+ recipient);

    }
}
public class MailNotification extends BaseNotification{
   
    public MailNotification(string recipient){
        super(recipient);
    }

    public string optionalMethod1(){
        string email = [select email from contact where email != null limit 1].email;
        System.debug(email);
        return email;
    } 

    public override void mandatoryMethod(){
        string email = optionalMethod();
        System.debug('Execute Child class method:'+email);
    }
}
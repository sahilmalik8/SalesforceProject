public abstract class BaseNotification {
    public string recipient;
    public BaseNotification(string recipient){
        this.recipient = recipient;
    }

    public string optionalMethod(){
        string email = [select email from contact where email != null limit 1].email;
        System.debug(email);
        return email;
    }

    public abstract void mandatoryMethod();
}
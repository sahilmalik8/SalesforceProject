global class CreateTaskFromEmail implements Messaging.InboundEmailHandler {
		
    global Messaging.InboundEmailResult handleInboundEmail(
    	Messaging.InboundEmail email,
        Messaging.InboundEnvelope envelope
    ){
        Messaging.InboundEmailResult result = new Messaging.InboundEmailResult();
        
        try{
            string senderEmail = envelope.fromAddress;
            string subject = email.subject;
            string body = email.plainTextBody;
            
            List<Contact> con = [Select Id From Contact Where Email = : senderEmail];
            
            if(!con.isEmpty()){
                Task t = new Task();
                t.WhoId = con[0].Id;
                t.Subject = 'Email Follow up:' + subject;
                t.Status = 'Not Started';
                t.Priority = 'Normal';
                t.Description = body;
                
                insert t;
            }else {
                System.debug('No Matching Contact Found for Email:'+ senderEmail);
            }
            
            result.success = true;
            
        }catch(Exception ex){
            result.success =  false;
            System.debug('Email incoming failed:'+ ex.getmessage());
        }
        
        return result;
    }
}
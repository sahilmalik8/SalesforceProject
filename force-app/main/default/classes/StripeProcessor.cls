public class StripeProcessor implements PaymentProcessor {
		
    public boolean processPayment(Decimal amount){
        	System.debug('Your payment of $'+amount+' is completed via Stripe.');
        return true;
    }
    
}
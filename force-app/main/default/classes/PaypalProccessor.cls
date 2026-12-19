public class PaypalProccessor implements PaymentProcessor {
		
    public boolean processPayment(Decimal amount){
        	System.debug('Your payment of $'+amount+' is completed via Paypal.');
        return true;
    }
}
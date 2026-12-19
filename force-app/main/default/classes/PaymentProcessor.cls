public interface PaymentProcessor {
	
    Boolean processPayment(Decimal amount);
}
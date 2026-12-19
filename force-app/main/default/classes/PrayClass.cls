public class PrayClass {
	
    public static void getRTr(){
        
        Id recTypeIdCustomer = RecordTypeCache.getInstance().getAccountRecordTypeId('Customer');
        Id recTypeIdPartner = RecordTypeCache.getInstance().getAccountRecordTypeId('Partner');
        system.debug('From Play Class::::'+recTypeIdCustomer+':'+recTypeIdPartner);
        RecordTypeCache.getInstance().addData('Sample Data Filed by PrayClass');
        PrediatorClass.getRT();
    }
}
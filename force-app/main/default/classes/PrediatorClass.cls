public class PrediatorClass {
    
    
    public static void getRT(){
        Id recTypeIdCustomer = RecordTypeCache.getInstance().getAccountRecordTypeId('Customer');
        Id recTypeIdPartner = RecordTypeCache.getInstance().getAccountRecordTypeId('Partner');
        system.debug(recTypeIdCustomer+':'+recTypeIdPartner);
        getagain();
    }
    
    public static void getagain(){
        String data = RecordTypeCache.getInstance().getData();
        system.debug(data+'____Display on PrediatorClass');
        
    }

}
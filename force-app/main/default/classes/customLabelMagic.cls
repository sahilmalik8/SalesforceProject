public with sharing class customLabelMagic {


    @AuraEnabled(cacheable=true)
    public static string setNotificaton(string orderNumber, string name, date orderDate){

        string orderDateString = string.valueOf(orderDate);
        list<string> placeHolder = new list<string>{
            orderNumber,
            name,
            orderDateString
        };
        string orderMsg = string.format(system.Label.Order_Delay_Msg,placeHolder);
        return orderMsg;
    }

    @AuraEnabled(cacheable=true)
    public static decimal getDiscount(){
        Discount_Policy__c dp = Discount_Policy__c.getInstance();
        system.debug(dp);
        decimal maxDiscount = dp.Max_Discount__c;
        system.debug(maxDiscount);
        return maxDiscount;
    }

    public static void getLeadRoutingTable(){
        Map<string,Lead_Routing_Rule__mdt> countryCode = new Map<string,Lead_Routing_Rule__mdt>();
        for(Lead_Routing_Rule__mdt lrr: Lead_Routing_Rule__mdt.getAll().values()){
            countryCode.put(lrr.Country_Code__c, lrr);
        }
        system.debug(countryCode);
        Lead_Routing_Rule__mdt india = countryCode.get('IN');
        system.debug(india.Queue_Developer_Name__c);
        system.debug(india.SLA_Hours__c);
    }
}
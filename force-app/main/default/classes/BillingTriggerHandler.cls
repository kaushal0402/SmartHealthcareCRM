public class BillingTriggerHandler {

    public static void beforeSave(List<Billing__c> bills){

        for(Billing__c b : bills){

            Decimal gst = b.Amount__c * 0.18;

            b.GST_Amount__c = gst;

            b.Total__c = b.Amount__c + gst;

        }

    }

}
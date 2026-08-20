trigger BillingTrigger on Billing__c (before insert, before update) {

    for (Billing__c bill : Trigger.new) {

        if (bill.Payment_Status__c == null) {
            bill.Payment_Status__c = 'Pending';
        }
    }
}
public with sharing class BillingService {

    @AuraEnabled(cacheable=true)
    public static List<Billing__c> getBills() {

        return [
            SELECT Id,
                   Name,
                   Patient__c,
                   Appointment__c,
                   Amount__c,
                   Payment_Status__c
            FROM Billing__c
            ORDER BY CreatedDate DESC
        ];
    }


    @AuraEnabled
    public static Billing__c createBill(
        Id patientId,
        Id appointmentId,
        Decimal amount
    ) {

        if (amount == null || amount <= 0) {
            throw new AuraHandledException(
                'Bill amount must be greater than 0.'
            );
        }

        Billing__c bill = new Billing__c();

        bill.Patient__c = patientId;
        bill.Appointment__c = appointmentId;
        bill.Amount__c = amount;
        bill.Payment_Status__c = 'Pending';

        insert bill;

        return bill;
    }
}
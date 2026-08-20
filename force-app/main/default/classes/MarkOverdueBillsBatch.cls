public class MarkOverdueBillsBatch implements Database.Batchable<sObject> {

    public Database.QueryLocator start(Database.BatchableContext bc) {
        Date today = Date.today();
        return Database.getQueryLocator([
            SELECT Id, Payment_Status__c, Payment_Date__c 
            FROM Billing__c 
            WHERE Payment_Date__c < :today 
            AND Payment_Status__c != 'Paid' 
            AND Payment_Status__c != 'Overdue'
        ]);
    }

    public void execute(Database.BatchableContext bc, List<sObject> scope) {
        List<Billing__c> billsToUpdate = new List<Billing__c>();
        
        for (sObject obj : scope) {
            Billing__c bill = (Billing__c) obj;
            bill.Payment_Status__c = 'Overdue';
            billsToUpdate.add(bill);
        }
        
        if (!billsToUpdate.isEmpty()) {
            update billsToUpdate;
        }
    }

    public void finish(Database.BatchableContext bc) {
        System.debug('MarkOverdueBillsBatch process completed successfully.');
    }
}
public class SendAppointmentReminderBatch implements Database.Batchable<sObject> {

    public Database.QueryLocator start(Database.BatchableContext bc) {
        Date tomorrow = Date.today().addDays(1);
        // Updated Patient__r.Email to Patient__r.Email__c below
        return Database.getQueryLocator([
            SELECT Id, Appointment_Date__c, Patient__r.Email__c, Patient__r.Name 
            FROM Appointment__c 
            WHERE Appointment_Date__c = :tomorrow 
            AND Patient__r.Email__c != NULL
        ]);
    }

    public void execute(Database.BatchableContext bc, List<Appointment__c> scope) {
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for (Appointment__c appt : scope) {
            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
            // Updated Patient__r.Email to Patient__r.Email__c below
            email.setToAddresses(new String[] { appt.Patient__r.Email__c });
            email.setSubject('Reminder: Appointment Tomorrow');
            email.setPlainTextBody('Hello ' + appt.Patient__r.Name + ',\n\nThis is a reminder for your appointment tomorrow!');
            emails.add(email);
        }

        if (!emails.isEmpty()) {
            Messaging.sendEmail(emails);
        }
    }

    public void finish(Database.BatchableContext bc) {
        System.debug('Reminders sent!');
    }
}
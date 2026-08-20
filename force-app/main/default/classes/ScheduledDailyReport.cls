public class ScheduledDailyReport implements Schedulable {
    public void execute(SchedulableContext sc) {
        Integer totalAppointments = [SELECT Count() FROM Appointment__c WHERE CreatedDate = TODAY];
        Integer overdueBills = [SELECT Count() FROM Billing__c WHERE Payment_Status__c = 'Overdue'];

        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setToAddresses(new String[] { UserInfo.getUserEmail() }); 
        email.setSubject('Daily Healthcare Summary Report - ' + Date.today().format());
        email.setPlainTextBody(
            'Daily Operations Summary:\n\n' +
            '- New Appointments Created Today: ' + totalAppointments + '\n' +
            '- Current Overdue Bills: ' + overdueBills + '\n\n' +
            'This is an automated daily system report.'
        );

        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ email });
    }
}
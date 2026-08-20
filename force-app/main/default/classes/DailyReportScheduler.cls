global class DailyReportScheduler implements Schedulable {

    global void execute(SchedulableContext sc) {

        // Count Patients
        Integer totalPatients = [
            SELECT COUNT()
            FROM Patient__c
        ];

        // Count Doctors
        Integer totalDoctors = [
            SELECT COUNT()
            FROM Doctor__c
        ];

        // Count Appointments
        Integer totalAppointments = [
            SELECT COUNT()
            FROM Appointment__c
        ];

        // Count today's appointments
        Integer todayAppointments = [
            SELECT COUNT()
            FROM Appointment__c
            WHERE Appointment_Date__c = TODAY
        ];

        // Count Bills
        Integer totalBills = [
            SELECT COUNT()
            FROM Billing__c
        ];

        // Create report text
        String report =
            'DAILY HEALTHCARE REPORT\n\n' +
            'Date: ' + String.valueOf(Date.today()) + '\n\n' +
            'Total Patients: ' + totalPatients + '\n' +
            'Total Doctors: ' + totalDoctors + '\n' +
            'Total Appointments: ' + totalAppointments + '\n' +
            'Today Appointments: ' + todayAppointments + '\n' +
            'Total Bills: ' + totalBills + '\n';

        System.debug(report);

        // Send report email
        Messaging.SingleEmailMessage email =
            new Messaging.SingleEmailMessage();

        email.setToAddresses(
            new String[] {
                UserInfo.getUserEmail()
            }
        );

        email.setSubject(
            'Daily Healthcare Report - ' + String.valueOf(Date.today())
        );

        email.setPlainTextBody(report);

        Messaging.sendEmail(
            new Messaging.SingleEmailMessage[] { email }
        );

        System.debug('Daily healthcare report sent successfully.');
    }
}
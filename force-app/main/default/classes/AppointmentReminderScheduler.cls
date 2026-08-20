global class AppointmentReminderScheduler implements Schedulable {

    global void execute(SchedulableContext sc) {

        Database.executeBatch(
            new SendAppointmentReminderBatch(),
            200
        );

        System.debug('Appointment reminder batch started successfully.');
    }
}
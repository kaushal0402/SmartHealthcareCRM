global class CleanupScheduler implements Schedulable {

    global void execute(SchedulableContext sc) {

        Database.executeBatch(
            new ArchiveOldAppointmentsBatch(),
            200
        );

        System.debug('Old appointment cleanup batch started successfully.');
    }
}
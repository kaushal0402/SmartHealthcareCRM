public class ScheduledRecordCleanup implements Schedulable {
    public void execute(SchedulableContext sc) {
        ArchiveOldAppointmentsBatch archiveBatch = new ArchiveOldAppointmentsBatch();
        Database.executeBatch(archiveBatch, 200);
    }
}
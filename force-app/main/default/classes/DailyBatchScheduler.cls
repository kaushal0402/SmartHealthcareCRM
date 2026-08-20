public class DailyBatchScheduler implements Schedulable {
    public void execute(SchedulableContext sc) {
        // Run all three batches daily
        Database.executeBatch(new ArchiveOldAppointmentsBatch(), 200);
        Database.executeBatch(new SendAppointmentReminderBatch(), 200);
        Database.executeBatch(new MarkOverdueBillsBatch(), 200);
    }
}
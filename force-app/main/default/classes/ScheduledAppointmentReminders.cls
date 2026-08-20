public class ScheduledAppointmentReminders implements Schedulable {
    public void execute(SchedulableContext sc) {
        SendAppointmentReminderBatch reminderBatch = new SendAppointmentReminderBatch();
        Database.executeBatch(reminderBatch, 200);
    }
}
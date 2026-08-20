String reminderJob = System.schedule(
    'Daily Appointment Reminders',
    '0 0 8 * * ?',
    new AppointmentReminderScheduler()
);

String reportJob = System.schedule(
    'Daily Healthcare Report',
    '0 0 9 * * ?',
    new DailyReportScheduler()
);

String cleanupJob = System.schedule(
    'Daily Appointment Cleanup',
    '0 0 1 * * ?',
    new CleanupScheduler()
);

System.debug('Reminder Job ID: ' + reminderJob);
System.debug('Report Job ID: ' + reportJob);
System.debug('Cleanup Job ID: ' + cleanupJob);
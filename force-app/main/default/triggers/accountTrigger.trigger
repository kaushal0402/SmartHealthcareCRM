trigger accountTrigger on Account (before insert, before update) {
    if (Trigger.isBefore) {
        AccountTriggerHandlers.checkAnnualRevenue(Trigger.new);
    }
}
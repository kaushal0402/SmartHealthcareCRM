trigger AccountTriggers on Account (after insert) {
    if (Trigger.isAfter && Trigger.isInsert) {
        AccountTriggersHandler.createAssociatedContacts(Trigger.new);
    }
}
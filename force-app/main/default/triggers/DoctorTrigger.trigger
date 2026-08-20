trigger DoctorTrigger on Doctor__c (before insert, before update) {

    for (Doctor__c doctor : Trigger.new) {

        if (doctor.Email__c != null) {
            doctor.Email__c = doctor.Email__c.trim().toLowerCase();
        }

        if (doctor.Phone__c != null) {
            doctor.Phone__c = doctor.Phone__c.trim();
        }
    }
}
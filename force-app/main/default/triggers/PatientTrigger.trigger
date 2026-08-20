trigger PatientTrigger on Patient__c (before insert) {

    for (Patient__c patient : Trigger.new) {

        if (patient.Phone__c != null) {
            patient.Phone__c = patient.Phone__c.trim();
        }

        if (patient.Email__c != null) {
            patient.Email__c =
                patient.Email__c.trim().toLowerCase();
        }
    }
}
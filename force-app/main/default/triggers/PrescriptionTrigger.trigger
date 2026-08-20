trigger PrescriptionTrigger on Prescription__c (before insert, before update) {

    for (Prescription__c prescription : Trigger.new) {

        if (prescription.Dosage__c == null ||
            prescription.Dosage__c.trim() == '') {

            prescription.addError(
                'Dosage cannot be blank.'
            );
        }
    }
}
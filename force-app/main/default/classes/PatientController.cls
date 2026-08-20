public with sharing class PatientController {

    @AuraEnabled(cacheable=true)
    public static List<Patient__c> getPatients() {
        return [
            SELECT Id, Patient_Name__c, Phone__c, Email__c
            FROM Patient__c
            ORDER BY Patient_Name__c
        ];
    }

    @AuraEnabled
    public static void savePatient(
        String patientName,
        String phone,
        String email,
        String gender,
        String bloodGroup,
        String address
    ) {

        Patient__c patient = new Patient__c();

        patient.Patient_Name__c = patientName;
        patient.Phone__c = phone;
        patient.Email__c = email;
        patient.Gender__c = gender;
        patient.Blood_Group__c = bloodGroup;
        patient.Address__c = address;

        insert patient;
    }
}
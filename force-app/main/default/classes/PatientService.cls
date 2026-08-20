public with sharing class PatientService {

    @AuraEnabled(cacheable=true)
    public static List<Patient__c> getPatients() {

        return [
            SELECT Id,
                   Name,
                   Patient_Name__c,
                   Phone__c,
                   Email__c,
                   Date_of_Birth__c,
                   Gender__c,
                   Blood_Group__c,
                   Address__c,
                   Age__c
            FROM Patient__c
            ORDER BY CreatedDate DESC
        ];
    }


    @AuraEnabled(cacheable=true)
    public static List<Patient__c> searchPatients(String searchKey) {

        String key = '%' + searchKey + '%';

        return [
            SELECT Id,
                   Name,
                   Patient_Name__c,
                   Phone__c,
                   Email__c,
                   Date_of_Birth__c,
                   Gender__c,
                   Blood_Group__c,
                   Address__c,
                   Age__c
            FROM Patient__c
            WHERE Patient_Name__c LIKE :key
            ORDER BY Patient_Name__c
        ];
    }


    @AuraEnabled
    public static Patient__c createPatient(
        String patientName,
        String phone,
        String email,
        Date dateOfBirth,
        String gender,
        String bloodGroup,
        String address
    ) {

        Patient__c patient = new Patient__c();

        // Name is Auto Number, so DO NOT set patient.Name
        patient.Patient_Name__c = patientName;
        patient.Phone__c = phone;
        patient.Email__c = email;
        patient.Date_of_Birth__c = dateOfBirth;
        patient.Gender__c = gender;
        patient.Blood_Group__c = bloodGroup;
        patient.Address__c = address;

        insert patient;

        return patient;
    }
}
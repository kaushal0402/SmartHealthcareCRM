public with sharing class DoctorService {

    @AuraEnabled(cacheable=true)
    public static List<Doctor__c> getDoctors() {

        return [
            SELECT Id,
                   Name,
                   Specialization__c,
                   Phone__c,
                   Email__c,
                   Experience__c
            FROM Doctor__c
            ORDER BY Name
        ];
    }


    @AuraEnabled(cacheable=true)
    public static List<Doctor__c> searchDoctors(String searchKey) {

        String key = '%' + searchKey + '%';

        return [
            SELECT Id,
                   Name,
                   Specialization__c,
                   Experience__c
            FROM Doctor__c
            WHERE Name LIKE :key
            ORDER BY Name
        ];
    }
}
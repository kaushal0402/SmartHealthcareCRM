public with sharing class PatientTriggerHandler {

    public static void beforeSave(List<Patient__c> patients){

        for(Patient__c p : patients){

            if(p.Patient_Name__c != null){
                p.Patient_Name__c = p.Patient_Name__c.toUpperCase();
            }

        }

    }

}
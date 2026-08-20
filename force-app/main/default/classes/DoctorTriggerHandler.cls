public class DoctorTriggerHandler {

    public static void beforeSave(List<Doctor__c> doctors){

        for(Doctor__c d : doctors){

            if(d.Experience__c < 0){

                d.addError('Experience cannot be negative.');

            }

        }

    }

}
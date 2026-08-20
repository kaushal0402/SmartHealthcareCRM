public class PrescriptionTriggerHandler {

    public static void beforeSave(List<Prescription__c> prescriptions){

        for(Prescription__c p : prescriptions){

            if(String.isBlank(p.Medicine__c)){

                p.addError('Medicine is required.');

            }

        }

    }

}
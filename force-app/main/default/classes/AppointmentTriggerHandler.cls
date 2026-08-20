public class AppointmentTriggerHandler {

    public static void beforeInsert(List<Appointment__c> appointments){

        for(Appointment__c app : appointments){

            List<Appointment__c> existing = [

                SELECT Id

                FROM Appointment__c

                WHERE Patient__c = :app.Patient__c

                AND Doctor__c = :app.Doctor__c

                AND Appointment_Date__c = :app.Appointment_Date__c

                LIMIT 1

            ];

            if(!existing.isEmpty()){

                app.addError('Appointment already exists.');

            }

        }

    }

}